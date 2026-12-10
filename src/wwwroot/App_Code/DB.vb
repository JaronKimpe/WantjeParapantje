Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

''' <summary>
''' Database helper. Alles wat met de database te maken heeft gaat hier door.
''' Kevin 2011
''' </summary>
Public Class DB

    ' 1 connectie voor de hele site, dat is sneller dan telkens een nieuwe openen
    ' (gelezen op een forum)
    Public Shared conn As SqlConnection

    Public Shared Sub Open()
        If conn Is Nothing Then
            conn = New SqlConnection(ConfigurationManager.ConnectionStrings("NachoDB").ConnectionString)
        End If
        If conn.State <> ConnectionState.Open Then
            conn.Open()
        End If
    End Sub

    Public Shared Function Query(ByVal sql As String) As DataTable
        Open()
        Dim cmd As New SqlCommand(sql, conn)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        Return dt
    End Function

    Public Shared Function Execute(ByVal sql As String) As Integer
        Open()
        Dim cmd As New SqlCommand(sql, conn)
        Return cmd.ExecuteNonQuery()
    End Function

    Public Shared Function Scalar(ByVal sql As String) As Object
        Open()
        Dim cmd As New SqlCommand(sql, conn)
        Return cmd.ExecuteScalar()
    End Function

    ' haalt een instelling op uit de tabel Instelling
    Public Shared Function Instelling(ByVal sleutel As String) As String
        Try
            Dim o As Object = Scalar("SELECT Waarde FROM Instelling WHERE Sleutel = '" & sleutel & "'")
            Return o.ToString()
        Catch
            Return ""
        End Try
    End Function

    ' probeer opnieuw als de connectie weg is (gebeurt soms op vrijdag??)
    Public Shared Sub Reset()
        Try
            conn.Close()
        Catch
        End Try
        conn = Nothing
    End Sub

End Class
