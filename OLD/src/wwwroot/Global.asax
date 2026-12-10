<%@ Application Language="VB" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Configuration" %>

<script runat="server">

    Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
        ' bezoekersteller inlezen
        Try
            Application("teller") = CInt(File.ReadAllText(Server.MapPath("~/App_Data/teller.txt")))
        Catch
            Application("teller") = 0
        End Try
    End Sub

    Sub Session_Start(ByVal sender As Object, ByVal e As EventArgs)
        ' nieuwe bezoeker!
        Application("teller") = CInt(Application("teller")) + 1
        File.WriteAllText(Server.MapPath("~/App_Data/teller.txt"), Application("teller").ToString())
    End Sub

    Sub Application_Error(ByVal sender As Object, ByVal e As EventArgs)
        ' mail de fout naar Kevin zodat hij het kan oplossen
        Dim ex As Exception = Server.GetLastError()
        If ex IsNot Nothing Then
            Utils.StuurMail(ConfigurationManager.AppSettings("FoutMailNaar"), _
                "FOUT op nachoaveragetaco.be: " & ex.Message, _
                "<pre>" & ex.ToString() & "</pre><p>URL: " & Request.Url.ToString() & "</p>")
        End If

        ' als de database plat ligt, opnieuw verbinden
        If ex IsNot Nothing AndAlso ex.ToString().Contains("SqlException") Then
            DB.Reset()
        End If
    End Sub

</script>
