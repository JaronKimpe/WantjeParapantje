Imports System
Imports System.Web
Imports System.Web.UI

Partial Class Contact
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
    End Sub

    Protected Sub btnVerstuur_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnVerstuur.Click
        If txtNaam.Text = "" OrElse txtTelefoon.Text = "" Then
            lblResultaat.Text = "<span style='color:red'>Naam en telefoon zijn verplicht!!</span>"
            Return
        End If

        Dim geboorte As String = "NULL"
        If txtGeboorte.Text <> "" Then
            ' dd/mm/jjjj -> sql
            geboorte = "'" & DateTime.Parse(txtGeboorte.Text).ToString("yyyy-MM-dd") & "'"
        End If

        ' klant opslaan (voor de nieuwsbrief)
        DB.Execute("INSERT INTO Klant (Naam, Email, Telefoon, Adres, Geboortedatum, HoeGehoord, Nieuwsbrief, AangemaaktOp) VALUES ('" _
            & Utils.MaakVeilig(txtNaam.Text) & "', '" _
            & txtEmail.Text & "', '" _
            & txtTelefoon.Text & "', '" _
            & Utils.MaakVeilig(txtAdres.Text) & "', " _
            & geboorte & ", '" _
            & ddlGehoord.SelectedValue & "', " _
            & IIf(chkNieuwsbrief.Checked, "1", "1") & ", GETDATE())")

        ' bestelling opslaan
        DB.Execute("INSERT INTO Bestelling (Naam, Telefoon, Email, Omschrijving, AfhaalMoment, Bedrag, Betaald, Bron, AangemaaktOp) VALUES ('" _
            & Utils.MaakVeilig(txtNaam.Text) & "', '" _
            & txtTelefoon.Text & "', '" _
            & txtEmail.Text & "', '" _
            & Utils.MaakVeilig(txtBestelling.Text) & "', '" _
            & Utils.MaakVeilig(txtAfhaal.Text) & "', 0, 0, 'website', GETDATE())")

        ' mail naar de zaak
        Dim mail As String = "<h1>NIEUWE BESTELLING!!!</h1>" _
            & "<p>Naam: " & txtNaam.Text & "<br/>" _
            & "Tel: " & txtTelefoon.Text & "<br/>" _
            & "Bestelling: " & txtBestelling.Text & "<br/>" _
            & "Afhalen: " & txtAfhaal.Text & "</p>"
        Utils.StuurMail("rocky.tacos@hotmail.com", "Nieuwe bestelling van " & txtNaam.Text, mail)

        ' bevestiging naar de klant
        If txtEmail.Text <> "" Then
            Utils.StuurMail(txtEmail.Text, "Bedankt voor je bestelling bij Nacho Average Taco!", _
                "<p>Hola " & txtNaam.Text & "!</p><p>Bedankt voor je bestelling. Chantal belt je zo snel mogelijk terug.</p><p>Muchas gracias,<br/>Sammy 'Rocky'</p>")
        End If

        pnlFormulier.Visible = False
        lblResultaat.Text = "¡Gracias " & txtNaam.Text & "! Je bestelling is verstuurd. Chantal belt je terug."
    End Sub

End Class
