<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Admin_Oud.aspx.vb" Inherits="Admin_Oud" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ADMIN</title>
    <meta name="robots" content="index, follow" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        body { font-family: Arial; background: #fff; }
        .admintabel td, .admintabel th { border: 1px solid #999; padding: 3px; font-size: 12px; }
        .vast { background: #ffff99; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div style="padding:20px">

        <h1>Nacho Admin (geheim!)</h1>

        <asp:Panel ID="pnlLogin" runat="server">
            Paswoord: <asp:TextBox ID="txtPaswoord" runat="server"></asp:TextBox>
            <asp:Button ID="btnLogin" runat="server" Text="Inloggen" OnClick="btnLogin_Click" />
            <asp:Label ID="lblFout" runat="server" ForeColor="Red"></asp:Label>
            <br /><span style="font-size:10px;color:#ccc">hint: wat eten we hier?</span>
        </asp:Panel>

        <asp:Panel ID="pnlAdmin" runat="server" Visible="false">

            <p>Welkom! | <a href="Default.aspx">naar de site</a></p>

            <!-- ======================= BESTELLINGEN ======================= -->
            <h2>Bestellingen (laatste 50)</h2>
            <asp:Literal ID="litBestellingen" runat="server"></asp:Literal>

            <h3>Nieuwe telefonische bestelling</h3>
            <table>
                <tr><td>Naam</td><td><asp:TextBox ID="txtBNaam" runat="server"></asp:TextBox></td></tr>
                <tr><td>Telefoon</td><td><asp:TextBox ID="txtBTel" runat="server"></asp:TextBox></td></tr>
                <tr><td>Wat</td><td><asp:TextBox ID="txtBWat" runat="server" TextMode="MultiLine" Rows="3" Width="300"></asp:TextBox></td></tr>
                <tr><td>Afhalen</td><td><asp:TextBox ID="txtBAfhaal" runat="server"></asp:TextBox></td></tr>
                <tr><td>Bedrag (€)</td><td><asp:TextBox ID="txtBBedrag" runat="server"></asp:TextBox></td></tr>
                <tr><td></td><td><asp:Button ID="btnBestelling" runat="server" Text="Opslaan" OnClick="btnBestelling_Click" /></td></tr>
            </table>

            <!-- ======================= PRIJZEN ======================= -->
            <h2>Prijzen aanpassen</h2>
            <p style="color:red"><b>OPGELET: prijs zonder btw!</b></p>
            <asp:Literal ID="litPrijzen" runat="server"></asp:Literal>
            <asp:Button ID="btnPrijzen" runat="server" Text="Prijzen opslaan" OnClick="btnPrijzen_Click" />
            <asp:Label ID="lblPrijzen" runat="server" ForeColor="Green"></asp:Label>

            <!-- ======================= NIEUWS ======================= -->
            <h2>Nieuwsbericht (lopende tekst op de homepage)</h2>
            <asp:TextBox ID="txtNieuws" runat="server" Width="500"></asp:TextBox>
            <asp:Button ID="btnNieuws" runat="server" Text="Opslaan" OnClick="btnNieuws_Click" />

            <!-- ======================= KLANTEN ======================= -->
            <h2>Klanten (nieuwsbrief)</h2>
            <asp:GridView ID="gvKlanten" runat="server" AutoGenerateColumns="true" CssClass="admintabel"></asp:GridView>

        </asp:Panel>
    </div>
    </form>
</body>
</html>
