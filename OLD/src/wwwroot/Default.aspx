<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Default.aspx.vb" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Nacho Average Taco - Kortrijk - Mexicaans eten - taco's - burrito's - afhaal - Kortrijk taco - beste taco Kortrijk</title>
    <meta name="keywords" content="taco, taco's, tacos, kortrijk, mexicaans, mexico, burrito, nacho, sombrero, afhaal, eten, restaurant, goedkoop, lekker, beste, gratis" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>
    <script type="text/javascript" src="js/kevin.js"></script>
</head>
<body onload="startSombrero(); startStatus();">
    <form id="form1" runat="server">
    <div id="wrapper">

        <!-- ============ HEADER (zelfde op elke pagina!) ============ -->
        <div id="header">
            <a href="Menu.aspx" id="menuknop"><img src="images/sombrero.gif" id="sombrero" alt="" border="0" /> MENU</a>
            <img src="images/logo.gif" id="logo" alt="Nacho Average Taco" />
            <div id="uren">
                <asp:Label ID="lblOpen" runat="server"></asp:Label><br />
                Open: <asp:Label ID="lblUren" runat="server"></asp:Label><br />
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

        <marquee scrollamount="4" class="nieuws"><asp:Label ID="lblNieuws" runat="server"></asp:Label></marquee>

        <table width="100%" cellpadding="10" cellspacing="0" border="0">
            <tr>
                <td valign="top" width="320">
                    <!-- foto van Memo aan de grill (de camera van Chantal, 12 megapixels!) -->
                    <img src="images/memo_grill_HQ.jpg" width="300" height="220" alt="Memo" />
                    <br />
                    <!-- mariachi muziek speler -->
                    <object type="application/x-shockwave-flash" data="flash/mp3player.swf" width="300" height="20">
                        <param name="movie" value="flash/mp3player.swf" />
                        <param name="flashvars" value="mp3=muziek/la_cucaracha.mp3&amp;autoplay=1&amp;loop=1" />
                    </object>
                </td>
                <td valign="top">
                    <h1>¡Bienvenidos!</h1>
                    <p>
                        Welkom bij <b>Nacho Average Taco</b>, de <u>enige echte</u> Mexicaanse taqueria van Kortrijk!!
                        Al onze taco's worden met liefde gemaakt door onze chef <b>Memo</b>, recht uit Guadalajara!
                    </p>
                    <p>
                        Kom langs voor afhaal of bel ons op <b>056 00 00 00</b>.
                        Je kan ook bestellen via ons <a href="Contact.aspx">online bestelformulier</a> (Chantal belt je terug).
                    </p>
                    <p class="klein">Taco van de week: <asp:Label ID="lblTacoVanDeWeek" runat="server"></asp:Label></p>
                    <p class="klein">Je bent bezoeker nummer <asp:Label ID="lblTeller" runat="server"></asp:Label></p>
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
