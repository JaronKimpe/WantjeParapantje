# NachoLogic.dll: reverse-engineering overview

> Source: `src/wwwroot/Bin/NachoLogic.dll`, decompiled with ILSpy (`ilspycmd` 11.2).
> The original source code is not in the repository. According to `README_KEVIN.txt`, it lives "on Kevin's laptop" (`Projecten\NachoLogic`).

## 1. Assembly metadata

| Property | Value |
|---|---|
| Title / Product | `NachoLogic` |
| Description | *"Prijzen en kortingen Nacho Average Taco"* (prices and discounts) |
| Company | Kevin Destoovere |
| Copyright | (c) Kevin 2016 |
| Version | 1.3.0.0 (assembly and file version) |
| Language | VB.NET (has the `My` namespace boilerplate and references `Microsoft.VisualBasic`) |
| Runtime | CLR v4.0.30319 (.NET Framework 4.x) |
| References | `mscorlib` 4.0, `System` 4.0, `Microsoft.VisualBasic` 10.0 |
| Size | 7,680 bytes |
| Strong name / signing | None |
| External dependencies | None. There is no database, config, or I/O access, only pure calculations. |

## 2. Structure

```
NachoLogic.dll
├── My.*                      (VB compiler-generated boilerplate, not used)
└── NachoLogic
    ├── Prijzen  (prices)
    │   ├── const BTW = 1.06
    │   ├── BerekenPrijs(centExcl As Integer) As Decimal
    │   └── NaarCentExcl(prijsIncl As Decimal) As Integer
    └── Korting  (discounts)
        ├── private vasteKlanten() As String   (hard-coded list)
        ├── IsVasteKlant(telefoon As String) As Boolean
        └── PasToe(bedrag As Decimal, telefoon As String) As Decimal
```

All public members are `Shared` (static). Neither class holds any state.

## 3. Class `NachoLogic.Prijzen` (prices)

### `BTW` constant
`Public Const BTW As Decimal = 1.06D`. This is a VAT multiplier of 6%, the Belgian rate for food. Because it is a `Const`, the value is compiled directly into the callers.

### `BerekenPrijs(centExcl As Integer) As Decimal`
Converts a database price (euro cents, **excluding** VAT) into a display price in euros, **including** VAT.

```csharp
return Math.Round(centExcl / 100m * 1.06m, 1);
```

| Input (cents excl.) | Exact incl. VAT | Result |
|---|---|---|
| 450 | 4.770 | **4.8** |
| 899 | 9.5294 | **9.5** |
| 250 | 2.650 | **2.6** (banker's rounding: midpoint rounds to the even digit) |

Notes:
- The result is rounded to **1 decimal (10 cents)**. The old in-site version, still commented out in `App_Code/Utils.vb`, rounded to **2 decimals**, so moving to the DLL changed customer-facing prices.
- `Math.Round(Decimal, Integer)` uses `MidpointRounding.ToEven`, so a midpoint value like x.x5 does not always round up.

### `NaarCentExcl(prijsIncl As Decimal) As Integer`
The reverse conversion: from a price including VAT in euros to cents excluding VAT.

```csharp
return Convert.ToInt32(prijsIncl / 1.06m * 100m);
```

- **Nothing in the site calls this method.**
- The conversion does not round-trip: 450 → `BerekenPrijs` → 4.8 → `NaarCentExcl` → **453**.

## 4. Class `NachoLogic.Korting` (discounts)

### Regular-customer list (`vasteKlanten`)
A private, hard-coded array of 4 phone numbers:

| # | Stored value | Format |
|---|---|---|
| 1 | `0477 12 34 56` | mobile, spaces |
| 2 | `0486/22.33.44` | mobile, slash and dots |
| 3 | `0475 55 66 77` | mobile, spaces |
| 4 | `056 22 11 00` | landline, spaces |

Adding a regular customer means changing the source, rebuilding the DLL, and redeploying it (see `README_KEVIN.txt`). That source is not available.

### `IsVasteKlant(telefoon As String) As Boolean`
Returns `True` when `telefoon.Trim()` **exactly** matches one of the stored numbers. It uses `Operators.CompareString(..., TextCompare:=False)`, which is a binary, ordinal comparison.

- `Nothing` returns `False`.
- The number is **not normalised**. `0486 22 33 44`, `0486223344`, and `+32 486 22 33 44` do **not** match entry #2, and `0477123456` does not match entry #1. Recognition depends on the customer or staff typing the number in exactly the stored format.

### `PasToe(bedrag As Decimal, telefoon As String) As Decimal`
Applies the discounts to an order amount:

```csharp
if (IsVasteKlant(telefoon)) bedrag *= 0.90m;   // regular customer: -10%
if (bedrag > 250m)          bedrag *= 0.95m;   // large order: -5%
return Math.Round(bedrag, 2);
```

Business rules:
1. **Regular customer discount: 10%.**
2. **Volume discount: an extra 5%** when the amount is **strictly above €250**. This check runs **after** the regular-customer discount, and the two discounts stack.
3. The result is rounded to cents, also with banker's rounding.

| Customer | Order | Calculation | To pay |
|---|---|---|---|
| Regular | €100.00 | ×0.90 | €90.00 |
| Other | €250.00 | not > 250 | €250.00 |
| Other | €250.01 | ×0.95 | **€237.51** |
| Other | €270.00 | ×0.95 | €256.50 |
| Regular | €270.00 | ×0.90 = 243, not > 250 | €243.00 |
| Regular | €300.00 | ×0.90 = 270, ×0.95 | €256.50 |

## 5. How the site uses it

All calls go through the wrapper class `App_Code/Utils.vb`:

| `Utils` wrapper | DLL method | Called from |
|---|---|---|
| `Utils.BerekenPrijs` | `Prijzen.BerekenPrijs` | `Menu.aspx.vb` (menu prices) |
| `Utils.IsVasteKlant` | `Korting.IsVasteKlant` | `Admin_Oud.aspx.vb` (★ marker in the order list) |
| `Utils.PasKortingToe` | `Korting.PasToe` | `Admin_Oud.aspx.vb` (order list and new phone order) |
| none | `Prijzen.NaarCentExcl` | not used |

`Admin_Oud.aspx.vb` also prints the assembly's `FullName` as diagnostic output.

## 6. Findings and risks

### In the DLL

| # | Finding | Impact |
|---|---|---|
| 1 | **The documented discount doesn't match the code.** The manual for Chantal says regular customers get **15%**. The code gives **10%**. | Staff and customers are told the wrong discount. |
| 2 | **Price cliff at €250.** An order of €250.01 costs €237.51, less than an order of exactly €250. | Customers can pay less by ordering more. Every amount between €250.01 and about €263.16 ends up cheaper than €250. |
| 3 | **Fragile phone matching.** There is no normalisation, and the stored formats are inconsistent. | Regular customers are often not recognised. |
| 4 | **Hard-coded customer data.** Personal phone numbers are compiled into the binary. | GDPR concern. Changes require a rebuild, and the source is missing. |
| 5 | **Prices rounded to 10 cents.** This changed the prices compared with the old 2-decimal logic. | Displayed prices differ from the exact VAT calculation by up to ±5 cents. |
| 6 | **Banker's rounding** in both methods. | Midpoint values sometimes round down, which surprises people. |
| 7 | **`NaarCentExcl` is unused and doesn't round-trip.** | Dead code. Using it later would introduce price drift. |
| 8 | **Single point of failure.** There is no source, no tests, and no signing. `README_KEVIN.txt` says "NIET VERWIJDEREN, anders werkt het menu niet meer" (don't delete it, or the menu stops working). | High bus factor (everything depends on one person) and the DLL cannot be maintained. |

### In the integration code (not in the DLL, but related)

| # | Finding | Location |
|---|---|---|
| 9 | **Double discount on phone orders.** `btnBestelling_Click` saves the amount **after** `PasKortingToe`. `LaadBestellingen` then applies `PasKortingToe` **again** to compute "Te betalen" (amount to pay). | `Admin_Oud.aspx.vb` |
| 10 | **Wrong conversion when saving prices.** The admin screen shows `CInt(cent / 100)` (whole euros, excluding VAT) and saves `CInt(p * 10)` (comment: *"*10 want centen"*, i.e. "×10 because cents"). It should multiply by 100. Every edited price is stored 10× too low. | `Admin_Oud.aspx.vb` |
| 11 | The phone number goes into the SQL `INSERT` unescaped (SQL injection). `MaakVeilig` is also not a real defence. | `Admin_Oud.aspx.vb`, `Utils.vb` |

## 7. Reconstructed source (VB.NET)

This is functionally equivalent to the decompiled IL, without the compiler-generated `My` boilerplate:

```vb
Namespace NachoLogic

    Public Class Prijzen
        Public Const BTW As Decimal = 1.06D

        Public Shared Function BerekenPrijs(ByVal centExcl As Integer) As Decimal
            Return Math.Round(centExcl / 100D * BTW, 1)
        End Function

        Public Shared Function NaarCentExcl(ByVal prijsIncl As Decimal) As Integer
            Return Convert.ToInt32(prijsIncl / BTW * 100D)
        End Function
    End Class

    Public Class Korting
        Private Shared ReadOnly vasteKlanten As String() = {
            "0477 12 34 56", "0486/22.33.44", "0475 55 66 77", "056 22 11 00"}

        Public Shared Function IsVasteKlant(ByVal telefoon As String) As Boolean
            If telefoon Is Nothing Then Return False
            For Each nr As String In vasteKlanten
                If nr = telefoon.Trim() Then Return True
            Next
            Return False
        End Function

        Public Shared Function PasToe(ByVal bedrag As Decimal, ByVal telefoon As String) As Decimal
            If IsVasteKlant(telefoon) Then bedrag *= 0.9D
            If bedrag > 250D Then bedrag *= 0.95D
            Return Math.Round(bedrag, 2)
        End Function
    End Class

End Namespace
```

## 8. Recommendations

1. Bring the reconstructed source (section 7) into the repository, so the DLL can be rebuilt without Kevin.
2. Move the regular-customer list to the database (`Klant` table) and normalise phone numbers (keep digits only) before comparing them.
3. Decide on the real discount percentage (10% or 15%) and on how the €250 threshold should work, for example a fixed amount off or a calculation on the original amount, to remove the price cliff.
4. Fix the double discount (#9) and the ×10 price bug (#10) in `Admin_Oud.aspx.vb`.
5. Add unit tests for the price and discount rules, including the rounding edge cases.
