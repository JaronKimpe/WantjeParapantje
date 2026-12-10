Imports System
Imports System.Configuration
Imports System.Net
Imports System.Net.Mail
Imports System.Web

''' <summary>
''' Handige functies
''' Prijzen en kortingen zitten in NachoLogic.dll (zie Bin)
''' </summary>
Public Class Utils

    Public Sub New()
        ' leeg
    End Sub

    ' ------------------------------------------------------------
    ' PRIJZEN
    ' ------------------------------------------------------------

    ' oude versie, nu in NachoLogic.dll (Kevin 2016)
    ' Public Shared Function BerekenPrijs(ByVal centExcl As Integer) As Decimal
    '     Dim btw As Decimal = 1.06D
    '     Return Math.Round(centExcl * btw / 100, 2)
    ' End Function

    Public Shared Function BerekenPrijs(ByVal centExcl As Integer) As Decimal
        Return NachoLogic.Prijzen.BerekenPrijs(centExcl)
    End Function

    Public Shared Function IsVasteKlant(ByVal telefoon As String) As Boolean
        Return NachoLogic.Korting.IsVasteKlant(telefoon)
    End Function

    Public Shared Function PasKortingToe(ByVal bedrag As Decimal, ByVal telefoon As String) As Decimal
        Return NachoLogic.Korting.PasToe(bedrag, telefoon)
    End Function

    ' ------------------------------------------------------------
    ' MAIL
    ' ------------------------------------------------------------

    Public Shared Sub StuurMail(ByVal naar As String, ByVal onderwerp As String, ByVal tekst As String)
        Try
            Dim smtp As New SmtpClient(ConfigurationManager.AppSettings("SmtpServer"), _
                CInt(ConfigurationManager.AppSettings("SmtpPoort")))
            smtp.EnableSsl = True
            smtp.Credentials = New NetworkCredential( _
                ConfigurationManager.AppSettings("SmtpGebruiker"), _
                ConfigurationManager.AppSettings("SmtpPaswoord"))
            Dim m As New MailMessage(ConfigurationManager.AppSettings("SmtpGebruiker"), naar, onderwerp, tekst)
            m.IsBodyHtml = True
            smtp.Send(m)
        Catch
            ' mail lukt soms niet, niet erg
        End Try
    End Sub

    ' ------------------------------------------------------------
    ' ANDERE
    ' ------------------------------------------------------------

    Public Shared Function MaakVeilig(ByVal s As String) As String
        ' tegen hackers
        If s Is Nothing Then Return ""
        Return s.Replace("'", "''").Replace("DROP", "").Replace("drop", "")
    End Function

End Class
