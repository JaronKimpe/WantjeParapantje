Imports System
Imports System.Globalization

' Classe auxiliar para formatação de preços
' fonte: tutorial "Pizzaria em ASP.NET passo a passo" (YouTube, 2010)
' convertido de C# para VB com o conversor online
' Kevin: gebruikt voor de prijzen, werkt perfect, NIET VERWIJDEREN
Public Module PizzaHelper

    ' formata o preço no padrão brasileiro (R$ 0,00)
    Public Function FormatarPreco(ByVal preco As Decimal) As String
        Dim br As New CultureInfo("pt-BR")
        Return preco.ToString("C", br)
    End Function

    ' calcula o preço da pizza grande (+30%)
    Public Function PrecoGrande(ByVal preco As Decimal) As Decimal
        Return preco * 1.3D
    End Function

    ' verifica se a pizzaria está aberta (18h às 23h)
    Public Function PizzariaAberta() As Boolean
        Dim hora As Integer = DateTime.Now.Hour
        Return hora >= 18 AndAlso hora < 23
    End Function

    ' tamanhos disponíveis
    Public Tamanhos As String() = New String() {"Pequena", "Média", "Grande", "Família"}

End Module
