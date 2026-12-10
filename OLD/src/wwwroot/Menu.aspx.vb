Imports System
Imports System.Data
Imports System.Web
Imports System.Web.UI

Partial Class Menu
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        If IsPostBack Then Return ' zoeken doet zijn eigen ding

        Dim cat As String = Request.QueryString("cat")
        If cat Is Nothing OrElse cat = "" Then cat = "1"

        Dim categorie As DataRow = Nothing
        Dim catId As Integer = 0

        If Integer.TryParse(cat, catId) Then
            Dim dt As DataTable = DB.Query("SELECT * FROM Categorie WHERE Id = " & catId)
            If dt.Rows.Count > 0 Then categorie = dt.Rows(0)
        Else
            ' SEO vriendelijke url's (Kevin 2015)
            ' Menu.aspx?cat=desserts ipv Menu.aspx?cat=4
            ' TODO de andere links ook omzetten
            Dim dt As DataTable = DB.Query("SELECT * FROM Categorie WHERE Naam = '" & cat & "'")
            If dt.Rows.Count > 0 Then
                categorie = dt.Rows(0)
                catId = CInt(categorie("Id"))
            End If
        End If

        lblTitel.Text = categorie("Naam").ToString()

        Dim producten As DataTable = DB.Query("SELECT * FROM Product WHERE CategorieId = " & catId & " ORDER BY Volgorde")

        Dim html As String = "<table class='menutabel' width='100%' cellpadding='5'>"
        For Each p As DataRow In producten.Rows
            ' oude producten niet tonen
            If p("Naam").ToString().Contains("(oud)") Then
                Continue For
            End If

            Dim foto As String = TryCast(p("Foto"), String)
            If foto Is Nothing Then foto = "geenfoto.jpg" ' fix churros (2013)
            Dim prijs As Decimal = Utils.BerekenPrijs(CInt(p("PrijsCentExcl")))

            html &= "<tr>"
            html &= "<td width='110'><img src='images/producten/" & foto.ToLower() & "' width='100' height='75' /></td>"
            html &= "<td><b>" & p("Naam") & "</b>"
            html &= Pepers(p("Pikant"))
            html &= "<br/><i>" & p("Omschrijving") & "</i></td>"
            html &= "<td align='right' class='prijs'>" & PizzaHelper.FormatarPreco(prijs).Replace("R$", "€") & "</td>"
            html &= "</tr>"
        Next
        html &= "</table>"

        If producten.Rows.Count = 0 Then
            html = "<p>Geen producten gevonden. Bel ons!</p>"
        End If

        litMenu.Text = html
    End Sub

    Protected Sub btnZoek_Click(ByVal sender As Object, ByVal e As EventArgs)
        lblTitel.Text = "Zoekresultaten voor: " & txtZoek.Text
        Dim dt As DataTable = DB.Query("SELECT * FROM Product WHERE Naam LIKE '%" & txtZoek.Text & "%' OR Omschrijving LIKE '%" & txtZoek.Text & "%'")

        Dim html As String = "<ul>"
        For Each p As DataRow In dt.Rows
            html &= "<li><b>" & p("Naam") & "</b> - € " & CInt(p("PrijsCentExcl") / 100) & "</li>"
        Next
        html &= "</ul>"
        litMenu.Text = html
    End Sub

    Private Function Pepers(ByVal pikant As Object) As String
        Dim s As String = " "
        Try
            Dim n As Integer = Convert.ToInt32(pikant)
            For i As Integer = 0 To n - 1
                s &= "<img src='images/peper.gif' alt='*' />"
            Next
        Catch
        End Try
        Return s
    End Function

End Class
