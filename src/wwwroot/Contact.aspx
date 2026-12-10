<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Contact.aspx.vb" Inherits="Contact" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contact - Nacho Average Taco - Kortrijk</title>
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>
    <script type="text/javascript" src="js/kevin.js"></script>
    <script type="text/javascript" src="http://maps.google.com/maps?file=api&amp;v=2&amp;key=ABQIAAAA-FAKE-KEY-kevin-2011-x8Yz"></script>
</head>
<body onload="startSombrero(); laadKaart();">
    <form id="form1" runat="server">
    <div id="wrapper">

        <!-- ============ HEADER (zelfde op elke pagina!) ============ -->
        <div id="header">
            <a href="Menu.aspx" id="menuknop"><img src="images/sombrero.gif" id="sombrero" alt="" border="0" /> MENU</a>
            <img src="images/logo.gif" id="logo" alt="Nacho Average Taco" />
            <div id="uren">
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

        <table width="100%" cellpadding="10">
            <tr>
                <td valign="top" width="45%">
                    <h2>Waar zijn we?</h2>
                    <p>
                        Nacho Average Taco<br />
                        Leieboord 7<br />
                        8500 Kortrijk<br />
                        (op wandelafstand van de Leieboorden!)
                    </p>
                    <div id="kaart" style="width:350px;height:250px;border:1px solid #000">Kaart laden...</div>

                    <h2>Openingsuren</h2>
                    <table class="uren" cellpadding="3">
                        <tr><td>Maandag</td><td>gesloten</td></tr>
                        <tr><td>Dinsdag</td><td>11u30 - 21u</td></tr>
                        <tr><td>Woensdag</td><td>11u30 - 21u</td></tr>
                        <tr><td>Donderdag</td><td>11u30 - 21u</td></tr>
                        <tr><td>Vrijdag</td><td>11u30 - 22u</td></tr>
                        <tr><td>Zaterdag</td><td>12u - 22u</td></tr>
                        <tr><td>Zondag</td><td>12u - 22u</td></tr>
                    </table>
                    <p class="klein">Feestdagen: zie Facebook</p>
                </td>
                <td valign="top">
                    <h2>Bestellen</h2>
                    <p>Vul dit formulier in en Chantal belt je zo snel mogelijk terug om je bestelling te bevestigen!</p>

                    <asp:Panel ID="pnlFormulier" runat="server">
                        <table>
                            <tr><td>Naam *</td><td><asp:TextBox ID="txtNaam" runat="server" Width="250"></asp:TextBox></td></tr>
                            <tr><td>Telefoon *</td><td><asp:TextBox ID="txtTelefoon" runat="server" Width="250"></asp:TextBox></td></tr>
                            <tr><td>E-mail</td><td><asp:TextBox ID="txtEmail" runat="server" Width="250"></asp:TextBox></td></tr>
                            <tr><td>Adres</td><td><asp:TextBox ID="txtAdres" runat="server" Width="250"></asp:TextBox></td></tr>
                            <tr><td>Geboortedatum</td><td><asp:TextBox ID="txtGeboorte" runat="server" Width="100"></asp:TextBox> <span class="klein">(dd/mm/jjjj, voor een verrassing op je verjaardag!)</span></td></tr>
                            <tr><td>Wat wil je bestellen? *</td><td><asp:TextBox ID="txtBestelling" runat="server" TextMode="MultiLine" Rows="5" Width="250"></asp:TextBox></td></tr>
                            <tr><td>Wanneer kom je halen?</td><td><asp:TextBox ID="txtAfhaal" runat="server" Width="250"></asp:TextBox></td></tr>
                            <tr><td>Hoe heb je ons gevonden?</td><td>
                                <asp:DropDownList ID="ddlGehoord" runat="server">
                                    <asp:ListItem>Google</asp:ListItem>
                                    <asp:ListItem>Facebook</asp:ListItem>
                                    <asp:ListItem>Via via</asp:ListItem>
                                    <asp:ListItem>Flyer</asp:ListItem>
                                    <asp:ListItem>Gouden Gids</asp:ListItem>
                                </asp:DropDownList></td></tr>
                            <tr><td></td><td><asp:CheckBox ID="chkNieuwsbrief" runat="server" Checked="true" Text="Ik wil de nieuwsbrief ontvangen" /></td></tr>
                            <tr><td></td><td><asp:Button ID="btnVerstuur" runat="server" Text="Verstuur bestelling!" OnClick="btnVerstuur_Click" /></td></tr>
                        </table>
                    </asp:Panel>
                    <asp:Label ID="lblResultaat" runat="server" CssClass="resultaat"></asp:Label>
                </td>
            </tr>
        </table>

        <!-- ============ FOOTER ============ -->
        <div id="footer">
            &copy; 2011 Nacho Average Taco - Website door <a href="mailto:kevin.destoovere@hotmail-test.com">Kevin D.</a>
            <br />Beste bekeken in Internet Explorer 8 op 1024x768
        </div>
    </div>
    </form>
</body>
</html>
