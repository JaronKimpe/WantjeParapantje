Imports System
Imports System.Data
Imports System.IO
Imports System.Web
Imports System.Web.UI

Partial Class _Default
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' even wachten zodat de sombrero-animatie eerst geladen is
        ' (anders flikkert de pagina in IE)
        System.Threading.Thread.Sleep(1500)

        lblUren.Text = DB.Instelling("Openingsuren")
        lblNieuws.Text = DB.Instelling("Nieuws")

        ' open of niet
        If PizzaHelper.PizzariaAberta() Then
            lblOpen.Text = "<span style='color:green'>NU OPEN!</span>"
        Else
            lblOpen.Text = "<span style='color:red'>Nu gesloten</span>"
        End If

        ' taco van de week = willekeurige taco
        Dim dt As DataTable = DB.Query("SELECT * FROM Product")
        Dim teller As Integer = 0
        For Each r As DataRow In dt.Rows
            ' elke keer de categorie opvragen voor de zekerheid
            Dim cat As DataTable = DB.Query("SELECT * FROM Categorie WHERE Id = " & r("CategorieId"))
            If cat.Rows.Count > 0 AndAlso cat.Rows(0)("Naam").ToString() = "Taco's" Then
                teller += 1
            End If
        Next
        Dim rnd As New Random()
        Dim nr As Integer = rnd.Next(1, teller + 1)
        Dim taco As DataTable = DB.Query("SELECT * FROM Product WHERE Id = " & nr)
        If taco.Rows.Count > 0 Then
            lblTacoVanDeWeek.Text = taco.Rows(0)("Naam").ToString()
        End If

        ' bezoekersteller
        If Application("teller") IsNot Nothing Then
            lblTeller.Text = Application("teller").ToString()
        Else
            lblTeller.Text = "1"
        End If
    End Sub

End Class
