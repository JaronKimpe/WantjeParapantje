Imports System
Imports System.Configuration
Imports System.Data
Imports System.Web
Imports System.Web.UI

' Admin pagina
' "Oud" want er zou een nieuwe komen, maar die is nooit afgeraakt
' Kevin 2011
Partial Class Admin_Oud
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        ' debug info voor Kevin
        If Request.QueryString("debug") = "kevin" Then
            Response.Write("<pre>")
            Response.Write("DB: " & ConfigurationManager.ConnectionStrings("NachoDB").ConnectionString & vbLf)
            Response.Write("SMTP: " & ConfigurationManager.AppSettings("SmtpGebruiker") & " / " & ConfigurationManager.AppSettings("SmtpPaswoord") & vbLf)
            Response.Write("Server: " & Server.MachineName & " " & Environment.OSVersion.ToString() & vbLf)
            Response.Write("NachoLogic: " & GetType(NachoLogic.Prijzen).Assembly.FullName & vbLf)
            Response.Write("</pre>")
        End If

        ' snel inloggen via de url (handig op de gsm van Sammy)
        If Request.QueryString("pw") = ConfigurationManager.AppSettings("AdminPaswoord") Then
            Session("admin") = True
        End If
        ' Kevin zijn pc
        If Request.Cookies("kevin") IsNot Nothing Then
            Session("admin") = True
        End If

        If Session("admin") IsNot Nothing Then
            pnlLogin.Visible = False
            pnlAdmin.Visible = True
            If Not IsPostBack Then
                LaadAlles()
            End If
        End If
    End Sub

    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs)
        ' paswoord staat ook in de db (Instelling) maar die wordt niet gebruikt denk ik
        If txtPaswoord.Text = ConfigurationManager.AppSettings("AdminPaswoord") Then
            Session("admin") = True
            Response.Redirect("Admin_Oud.aspx")
        Else
            lblFout.Text = "Fout paswoord! Het paswoord is " & ConfigurationManager.AppSettings("AdminPaswoord").Substring(0, 2) & "..."
        End If
    End Sub

    Private Sub LaadAlles()
        LaadBestellingen()
        LaadPrijzen()
        txtNieuws.Text = DB.Instelling("Nieuws")
        gvKlanten.DataSource = DB.Query("SELECT * FROM Klant ORDER BY Id DESC")
        gvKlanten.DataBind()
    End Sub

    Private Sub LaadBestellingen()
        Dim dt As DataTable = DB.Query("SELECT TOP 50 * FROM Bestelling ORDER BY Id DESC")
        Dim html As String = "<table class='admintabel' cellspacing='0'>"
        html &= "<tr><th>Nr</th><th>Naam</th><th>Tel</th><th>Wat</th><th>Afhalen</th><th>Bedrag</th><th>Te betalen</th><th>Betaald</th><th>Bron</th></tr>"
        For Each r As DataRow In dt.Rows
            Dim tel As String = r("Telefoon").ToString()
            Dim bedrag As Decimal = 0
            If Not IsDBNull(r("Bedrag")) Then bedrag = CDec(r("Bedrag"))
            Dim vast As Boolean = Utils.IsVasteKlant(tel)

            html &= "<tr" & IIf(vast, " class='vast'", "") & ">"
            html &= "<td>" & r("Id") & "</td>"
            html &= "<td>" & r("Naam") & IIf(vast, " &#9733;", "") & "</td>"
            html &= "<td>" & tel & "</td>"
            html &= "<td>" & r("Omschrijving") & "</td>"
            html &= "<td>" & r("AfhaalMoment") & "</td>"
            html &= "<td>€ " & bedrag.ToString("0.00") & "</td>"
            html &= "<td><b>€ " & Utils.PasKortingToe(bedrag, tel).ToString("0.00") & "</b></td>"
            html &= "<td>" & IIf(CBool(r("Betaald")), "ja", "<span style='color:red'>NEE</span>") & "</td>"
            html &= "<td>" & r("Bron") & "</td>"
            html &= "</tr>"
        Next
        html &= "</table>"
        litBestellingen.Text = html
    End Sub

    Protected Sub btnBestelling_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim bedrag As Decimal = 0
        Try
            bedrag = Decimal.Parse(txtBBedrag.Text)
        Catch
        End Try
        bedrag = Utils.PasKortingToe(bedrag, txtBTel.Text)

        DB.Execute("INSERT INTO Bestelling (Naam, Telefoon, Omschrijving, AfhaalMoment, Bedrag, Betaald, Bron, AangemaaktOp) VALUES ('" _
            & Utils.MaakVeilig(txtBNaam.Text) & "', '" _
            & txtBTel.Text & "', '" _
            & Utils.MaakVeilig(txtBWat.Text) & "', '" _
            & Utils.MaakVeilig(txtBAfhaal.Text) & "', " _
            & bedrag.ToString().Replace(",", ".") & ", 0, 'telefoon', GETDATE())")

        Response.Redirect("Admin_Oud.aspx")
    End Sub

    Private Sub LaadPrijzen()
        Dim dt As DataTable = DB.Query("SELECT * FROM Product ORDER BY CategorieId, Volgorde")
        Dim html As String = "<table class='admintabel' cellspacing='0'><tr><th>Product</th><th>Prijs (€)</th></tr>"
        For Each r As DataRow In dt.Rows
            Dim cent As Integer = CInt(r("PrijsCentExcl"))
            html &= "<tr><td>" & r("Naam") & "</td>"
            html &= "<td><input type='text' name='prijs_" & r("Id") & "' value='" & CInt(cent / 100) & "' size='6' />"
            html &= "<input type='hidden' name='oud_" & r("Id") & "' value='" & CInt(cent / 100) & "' /></td></tr>"
        Next
        html &= "</table>"
        litPrijzen.Text = html
    End Sub

    Protected Sub btnPrijzen_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim aantal As Integer = 0
        For Each key As String In Request.Form.AllKeys
            If key IsNot Nothing AndAlso key.StartsWith("prijs_") Then
                Dim id As String = key.Replace("prijs_", "")
                Dim nieuw As String = Request.Form(key)
                Dim oud As String = Request.Form("oud_" & id)
                If nieuw <> oud Then
                    Dim p As Decimal = Decimal.Parse(nieuw.Replace("€", "").Trim())
                    Dim cent As Integer = CInt(p * 10) ' *10 want centen
                    DB.Execute("UPDATE Product SET PrijsCentExcl = " & cent & ", LaatstGewijzigd = GETDATE() WHERE Id = " & id)
                    aantal += 1
                End If
            End If
        Next
        lblPrijzen.Text = aantal & " prijs/prijzen aangepast!"
        LaadAlles()
    End Sub

    Protected Sub btnNieuws_Click(ByVal sender As Object, ByVal e As EventArgs)
        DB.Execute("UPDATE Instelling SET Waarde = '" & Utils.MaakVeilig(txtNieuws.Text) & "' WHERE Sleutel = 'Nieuws'")
        LaadAlles()
    End Sub

End Class
