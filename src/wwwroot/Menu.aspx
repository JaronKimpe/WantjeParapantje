<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Menu.aspx.vb" Inherits="Menu" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Menu - Nacho Average Taco - Kortrijk</title>
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>
    <script type="text/javascript" src="js/kevin.js"></script>
</head>
<body onload="startSombrero();">
    <form id="form1" runat="server">
    <div id="wrapper">

        <!-- ============ HEADER (zelfde op elke pagina!) ============ -->
        <div id="header">
            <a href="Menu.aspx" id="menuknop"><img src="images/sombrero.gif" id="sombrero" alt="" border="0" /> MENU</a>
            <img src="images/logo.gif" id="logo" alt="Nacho Average Taco" />
            <div id="uren">
                Open van dinsdag tot zondag<br />
                11u30 - 21u<br />
                Bel: 056 00 00 00
            </div>
        </div>
        <div id="nav">
            <a href="Default.aspx">Home</a> |
            <a href="Menu.aspx?cat=1">Taco's</a> |
            <a href="Menu.aspx?cat=6">Quesadilla's</a> |
            <a href="Menu.aspx?cat=4">Burrito's</a> |
            <a href="Menu.aspx?cat=desserts">Desserts</a> |
            <a href="Menu.aspx?cat=5">Dranken</a> |
            <a href="Contact.aspx">Contact &amp; bestellen</a>
        </div>
        <!-- ============ EINDE HEADER ============ -->

        <div id="zoek">
            Zoeken: <asp:TextBox ID="txtZoek" runat="server" Width="150"></asp:TextBox>
            <asp:Button ID="btnZoek" runat="server" Text="Zoek!" OnClick="btnZoek_Click" />
        </div>

        <h1><asp:Label ID="lblTitel" runat="server"></asp:Label></h1>

        <asp:Literal ID="litMenu" runat="server"></asp:Literal>

        <p class="klein">
            Alle prijzen incl. BTW. Prijzen kunnen wijzigen. Foto's zijn sfeerbeelden.
            Allergieën? Vraag het aan onze medewerkers.
        </p>

        <!-- ============ FOOTER ============ -->
        <div id="footer">
            &copy; 2011 Nacho Average Taco - Website door <a href="mailto:kevin.destoovere@hotmail-test.com">Kevin D.</a>
            <br />Beste bekeken in Internet Explorer 8 op 1024x768
        </div>
    </div>
    </form>
</body>
</html>
