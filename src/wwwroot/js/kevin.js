// kevin.js - alle javascript van de site
// (c) Kevin Destoovere 2011

// ---- knipperend sombreerotje ----
var sombreroAan = true;
function startSombrero() {
    setInterval(function () {
        var s = document.getElementById('sombrero');
        if (s == null) return;
        sombreroAan = !sombreroAan;
        s.style.visibility = sombreroAan ? 'visible' : 'hidden';
    }, 500);

    // in december sneeuw!!
    var d = new Date();
    if (d.getMonth() == 11) {
        for (var i = 0; i < 40; i++) {
            document.write('<div class="sneeuw" style="position:absolute;left:' + Math.random() * 1000 + 'px;top:' + Math.random() * 800 + 'px">*</div>');
        }
    }
}

// ---- tekst in de statusbalk ----
var statusTekst = "   ***   Welkom bij Nacho Average Taco!!! De lekkerste taco's van Kortrijk!!!   ***   ";
function startStatus() {
    window.status = statusTekst;
    statusTekst = statusTekst.substring(1) + statusTekst.substring(0, 1);
    setTimeout("startStatus()", 100);
}

// ---- rechtsklik uitschakelen (tegen het kopieren van de foto's) ----
document.oncontextmenu = function () {
    alert("(c) Nacho Average Taco - niet kopieren aub!");
    return false;
};

// ---- google maps (contact pagina) ----
function laadKaart() {
    if (typeof GBrowserIsCompatible == 'undefined') {
        document.getElementById('kaart').innerHTML = 'Kaart kon niet geladen worden.';
        return;
    }
    if (GBrowserIsCompatible()) {
        var map = new GMap2(document.getElementById("kaart"));
        map.setCenter(new GLatLng(50.8282, 3.2649), 16);
        map.addOverlay(new GMarker(new GLatLng(50.8282, 3.2649)));
    }
}

// ---- oud: popup met actie (niet meer gebruikt) ----
function toonActie() {
    // window.open('actie.html', 'actie', 'width=400,height=300');
}
