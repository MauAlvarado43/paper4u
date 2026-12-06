<%-- 
    Document   : simulator
    Created on : 07-may-2019, 9:47:32
    Author     : Mauricio
--%>

<%@page import="Controller.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head> 
        <title>Inventario</title>
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta http-equiv="Content-Type" content="text/html;charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="js/logic.js"></script>
        <script src="js/morris.min.js"></script>
        <script src="http://cdnjs.cloudflare.com/ajax/libs/raphael/2.1.0/raphael-min.js"></script>
          <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
  <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

  <style type="text/css">
@import "https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700";
*
{
	font-family: 'Poppins', sans-serif;
	
}
/* devanagari */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 300;
  src: local('Poppins Light'), local('Poppins-Light'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLDz8Z11lFc-K.woff2) format('woff2');
  unicode-range: U+0900-097F, U+1CD0-1CF6, U+1CF8-1CF9, U+200C-200D, U+20A8, U+20B9, U+25CC, U+A830-A839, U+A8E0-A8FB;
}
/* latin-ext */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 300;
  src: local('Poppins Light'), local('Poppins-Light'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLDz8Z1JlFc-K.woff2) format('woff2');
  unicode-range: U+0100-024F, U+0259, U+1E00-1EFF, U+2020, U+20A0-20AB, U+20AD-20CF, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 300;
  src: local('Poppins Light'), local('Poppins-Light'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLDz8Z1xlFQ.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+2074, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* devanagari */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 400;
  src: local('Poppins Regular'), local('Poppins-Regular'), url(https://fonts.gstatic.com/s/poppins/v6/pxiEyp8kv8JHgFVrJJbecmNE.woff2) format('woff2');
  unicode-range: U+0900-097F, U+1CD0-1CF6, U+1CF8-1CF9, U+200C-200D, U+20A8, U+20B9, U+25CC, U+A830-A839, U+A8E0-A8FB;
}
/* latin-ext */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 400;
  src: local('Poppins Regular'), local('Poppins-Regular'), url(https://fonts.gstatic.com/s/poppins/v6/pxiEyp8kv8JHgFVrJJnecmNE.woff2) format('woff2');
  unicode-range: U+0100-024F, U+0259, U+1E00-1EFF, U+2020, U+20A0-20AB, U+20AD-20CF, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 400;
  src: local('Poppins Regular'), local('Poppins-Regular'), url(https://fonts.gstatic.com/s/poppins/v6/pxiEyp8kv8JHgFVrJJfecg.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+2074, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* devanagari */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 500;
  src: local('Poppins Medium'), local('Poppins-Medium'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLGT9Z11lFc-K.woff2) format('woff2');
  unicode-range: U+0900-097F, U+1CD0-1CF6, U+1CF8-1CF9, U+200C-200D, U+20A8, U+20B9, U+25CC, U+A830-A839, U+A8E0-A8FB;
}
/* latin-ext */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 500;
  src: local('Poppins Medium'), local('Poppins-Medium'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLGT9Z1JlFc-K.woff2) format('woff2');
  unicode-range: U+0100-024F, U+0259, U+1E00-1EFF, U+2020, U+20A0-20AB, U+20AD-20CF, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 500;
  src: local('Poppins Medium'), local('Poppins-Medium'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLGT9Z1xlFQ.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+2074, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* devanagari */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 600;
  src: local('Poppins SemiBold'), local('Poppins-SemiBold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLEj6Z11lFc-K.woff2) format('woff2');
  unicode-range: U+0900-097F, U+1CD0-1CF6, U+1CF8-1CF9, U+200C-200D, U+20A8, U+20B9, U+25CC, U+A830-A839, U+A8E0-A8FB;
}
/* latin-ext */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 600;
  src: local('Poppins SemiBold'), local('Poppins-SemiBold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLEj6Z1JlFc-K.woff2) format('woff2');
  unicode-range: U+0100-024F, U+0259, U+1E00-1EFF, U+2020, U+20A0-20AB, U+20AD-20CF, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 600;
  src: local('Poppins SemiBold'), local('Poppins-SemiBold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLEj6Z1xlFQ.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+2074, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* devanagari */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 700;
  src: local('Poppins Bold'), local('Poppins-Bold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLCz7Z11lFc-K.woff2) format('woff2');
  unicode-range: U+0900-097F, U+1CD0-1CF6, U+1CF8-1CF9, U+200C-200D, U+20A8, U+20B9, U+25CC, U+A830-A839, U+A8E0-A8FB;
}
/* latin-ext */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 700;
  src: local('Poppins Bold'), local('Poppins-Bold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLCz7Z1JlFc-K.woff2) format('woff2');
  unicode-range: U+0100-024F, U+0259, U+1E00-1EFF, U+2020, U+20A0-20AB, U+20AD-20CF, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: 700;
  src: local('Poppins Bold'), local('Poppins-Bold'), url(https://fonts.gstatic.com/s/poppins/v6/pxiByp8kv8JHgFVrLCz7Z1xlFQ.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+2074, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

    .ui-datepicker,
.ui-datepicker table,
.ui-datepicker tr,
.ui-datepicker td,
.ui-datepicker th {
    margin: 0;
    padding: 0;
    border: none;
    border-spacing: 0;
  font-family: 'Poppins';
  font-size: 12px;
}

.ui-datepicker {
    display: none;
    width: 340px;
    padding: 35px;
    cursor: default;
 
    text-transform: uppercase;
    font-family: 'Poppins';
    font-size: 12px;
 
    background: white;
    border: 2px solid black; 
 
    -webkit-border-radius: 3px;
    -moz-border-radius: 3px;
    border-radius: 3px;
 
}

.ui-datepicker-header {
    position: relative;
    padding-bottom: 10px;
    border-bottom: 2px solid black;
}
 
.ui-datepicker-title { text-align: center; }
 
.ui-datepicker-month {
    position: relative;
    padding-right: 15px;
    color: black;
}
 
.ui-datepicker-year {
    padding-left: 8px;
    color: black;
}

.ui-datepicker-month:before {
    display: block;
    position: absolute;
    top: 5px;
    right: 0;
    width: 5px;
    height: 5px;
    content: '';
 
    background: #a5cd4e;
    background: -moz-linear-gradient(top, #a5cd4e 0%, #6b8f1a 100%);
    background: -webkit-gradient(linear, left top, left bottom, color-stop(0%,#a5cd4e), color-stop(100%,#6b8f1a));
    background: -webkit-linear-gradient(top, #a5cd4e 0%,#6b8f1a 100%);
    background: -o-linear-gradient(top, #a5cd4e 0%,#6b8f1a 100%);
    background: -ms-linear-gradient(top, #a5cd4e 0%,#6b8f1a 100%);
    background: linear-gradient(top, #a5cd4e 0%,#6b8f1a 100%);
 
    -webkit-border-radius: 5px;
    -moz-border-radius: 5px;
    border-radius: 5px;
}

.ui-datepicker-prev,
.ui-datepicker-next {
    position: absolute;
    top: -2px;
    padding: 5px;
    cursor: pointer;
}
 
.ui-datepicker-prev {
    left: 0;
    padding-left: 0;
}
 
.ui-datepicker-next {
    right: 0;
    padding-right: 0;
}
 
.ui-datepicker-prev span,
.ui-datepicker-next span{
    display: block;
    width: 5px;
    height: 5px;
    text-indent: -9999px;
 
    border: 1px solid black; 
     background: #460072;
     -webkit-transform: rotate(45deg);
     -moz-transform: rotate(45deg);
     -ms-transform: rotate(45deg);
     -o-transform: rotate(45deg);
     transform: rotate(45deg);
}
 
.ui-datepicker-prev span { background-position: 0px 0px; }
 
.ui-datepicker-next span { background-position: -5px 0px; }
 
.ui-datepicker-prev-hover span { background-position: 0px -10px; }
 
.ui-datepicker-next-hover span { background-position: -5px -10px; }

.ui-datepicker-calendar th {
    padding-top: 15px;
    padding-bottom: 10px;
 
    text-align: center;
    font-weight: bold;

    color: black;
}

.ui-datepicker-calendar td {
    padding: 0 7px;
    text-align: center;
    line-height: 26px;
}
 
.ui-datepicker-calendar .ui-state-default {
    display: block;
    width: 26px;
    outline: none;
 
    text-decoration: none;
    color: black;
 
    border: 1px solid transparent;
}

.ui-datepicker-calendar .ui-state-active {
    color: #6a9113;
    border: 1px solid #6a9113;
}
 
.ui-datepicker-other-month .ui-state-default { color: #565656; }

  </style>  

  <script>
  $( function() {
    $( "#datepicker" ).datepicker();
  } );
  </script>
  <style> 
      body{
          background-color: #7386D5;
      }
      .back{
          text-decoration: none;
          float: right;
          padding: 10px;
          border-radius: 2em;
          transition: .6s all;
      }
      .back:link{
          text-decoration: none;
          color: black;
      }
      .back:visited{
          text-decoration: none;
          color:black;
      }
      .back:hover{
          color: white;
          background: #7386D5;
      }
      #map {
    height: 60%;
    width:100%;
    align-content: left;
    align-self: left;
    align-items: left;
		border: 5px;
    border-color: red;

      }
     .xd{
      padding-right: 0;
      position: absolute right;
      align-self: right;
      align-items: right;
      align-content: right;
     }
      
      .line {
    width: 100%;
    height: 1px;
    border-bottom: 1px dashed #ddd;
    margin: 40px 0;
}
.analisis:focus{
    outline: none;
}
  </style> 
</head> 

        
  <body onload="$('#e1').hide(); $('#e2').hide(); $('#e3').hide(); $('#e4').hide(); $('#e5').hide(); $('#e6').hide(); $('#e7').hide();
        $('#e8').hide(); $('#e9').hide(); $('#e10').hide(); $('#e11').hide(); $('#e12').hide();$('#e13').hide();$('#e14').hide();
        $('#e15').hide();$('#e16').hide();$('#e17').hide();$('#ee').hide(); $('#pp').hide(); $('graph11').hide(); $('#graph22').hide();">
      <!--Contenedor de carga-->
      <div id="contenedor_carga">
		<div id="carga">	
		</div>
	</div>
    <table align='right' class="xd">
      <tr><td>
      <table>
    <%
    java.sql.Connection con1 = Connection.getConnection();
    java.sql.Statement set1 = con1.createStatement();
    java.sql.ResultSet rs1 = set1.executeQuery("select * from mubicacion");
    int j = 1;
    while (rs1.next()){
//Poner un input dependiendo de cuantas papelerías esten en la base de datos
    %>
    <tr>
        <td><input type="text" id="p<%= j %>" readonly="readonly" hidden="return true"></td>
    </tr>
    <%
        j++;
    }
    %>
    </table></td><td>
        <table hidden="return true">
            <tr>
        <td><input type='text' id='e1' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e2' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e3' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e4' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e5' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e6' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e7' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e8' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e9' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e10' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e11' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e12' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e13' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e14' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e15' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e16' readonly='readonly'></td>
      </tr>
            <tr>
        <td><input type='text' id='e17' readonly='readonly'></td>
      </tr>
            <tr>
          <td><input type='text' id='pp' readonly='readonly'></td>
      </tr>
      <tr>
          <td><input type='text' id='ee' readonly='readonly'></td>
      </tr>
    </table></td></tr>
        </table>
    <section>
        <div style=" position: flex; width: 60%;padding-left: 5%; padding-right: 5%; padding-top: 3%; padding-bottom: 3%; margin-left: 20%; background-color: white; margin-top: 5%;"> 
            <a href="index.html" class="back">Index</a>
            <br>
            <h1 style="font-size: 40px;">Bienvenido al simulador</h1>
            <br>
            <h2>1.- Seleccione el lugar</h2>
            <div class="line"></div>
            <div id ='map'> </div> 
        
        <h4 hidden="return true">px: <input type='text' id='px' readonly='readonly'> py: <input type='text' id='py' readonly='readonly'></h4>
      
  <script src='https://maps.googleapis.com/maps/api/js?key=TU_GOOGLE_MAPS_KEY&callback=initMap' async defer></script>
  <script>

function validarPunto(e,field){
  key = e.keyCode ? e.keyCode : e.which
  var campo1 = field.value;
  
  if ((key >= 48 && key <= 57) || (key == 46 && campo1.split(".").length <= 1) || (key == 45 && campo1.substring(0,1) == "")) return true;

  else return false;

}

function validarNumber(e,field){
  key = e.keyCode ? e.keyCode : e.which
  var campo1 = field.value;
  
  if (key >= 48 && key <= 57) return true;

  else return false;

}
    
    document.onkeydown = function (event) {
        event = (event || window.event);
        if (event.keyCode == 187) {
            return false;
        }
        else if(event.keyCode == 189)
          {return false;}
    }

//Creación del mapa

    var posmarker;
    var map;

    var locationRio = {lat: -22.915, lng: -43.197};
    var Magdalena_Contreras = {
        north: 19.332878,
        south: 19.294102,
        west: -99.256533,
        east: -99.210485,
      };
    function initMap() {
        map = new google.maps.Map(document.getElementById('map'), {
        center: {lat:19.313490,lng:-99.233509},
        zoom: 14,
        restriction: {
        latLngBounds: Magdalena_Contreras,
        strictBounds: false,
        },
        fullscreenControl:false
    });
    google.maps.event.addListener(map, 'zoom_changed', function() {
        if (map.getZoom() < 14) map.setZoom(14);
    });
    var image = 'img/icono.png';
    var ubicate = 'img/ubicacion.png';
    var school = 'img/school.png';
    var markerewr = new google.maps.Marker({
    position: {lat:19.315110290470056,lng:-99.23098121667482},
    map: map,
    animation: google.maps.Animation.DROP,
    draggable:true,
    title:'P2U',
    description:'Aquí está tu papelería',
    icon: image
    });
    <%
    java.sql.Connection con = Connection.getConnection();
    java.sql.Statement set = con.createStatement();
    java.sql.ResultSet rs = set.executeQuery("select * from mubicacion");
    int i = 1;
    while (rs.next()){
//Crear puntos del mapa
    %>
    var papeleria<%=i%> = new google.maps.Marker({
    position: {lat:<%= Float.parseFloat(rs.getString("Pos_y")) %>,lng:<%= Float.parseFloat(rs.getString("Pos_x")) %>},
    map: map,
    animation: google.maps.Animation.DROP,
    draggable:false,
    title:'<%= rs.getString("Des_ubi") %>',
    size: new google.maps.Size(15, 20),
    icon: ubicate
    });  
    <%
    i++;
    }
    %>
    
var points = {
Escuela1:{center:{lat:19.321423,lng:-99.222791},name:'Colegio New South Wales'},
Escuela2:{center:{lat:19.310934,lng:-99.226053},name:'Colegio Sagrado Corazón'},
Escuela3:{center:{lat:19.311481,lng:-99.229733},name:'Conalep Magdalena Contreras Informática'},
Escuela4:{center:{lat:19.310185,lng:-99.230334},name:'Escuela Primaria Maestros Mexicanos'},
Escuela5:{center:{lat:19.307350,lng:-99.230634},name:'Escuela Webster'},
Escuela6:{center:{lat:19.306074,lng:-99.233674},name:'Escuela Mariano Abasolo'},
Escuela7:{center:{lat:19.310691,lng:-99.244474},name:'Colegio de Bachilleres #5'},
Escuela8:{center:{lat:19.307930,lng:-99.255987},name:'IEMS Magdalena Contreras'},
Escuela9:{center:{lat:19.316711,lng:-99.253804},name:'Centro de Atención Psicopedagógico'},
Escuela10:{center:{lat:19.315785,lng:-99.249601},name:'Escuela Primaria Gambia'},
Escuela11:{center:{lat:19.316980,lng:-99.248919},name:'Escuela Primaria Dr Nabor'},
Escuela12:{center:{lat:19.316838,lng:-99.243520},name:'Colegio Juan de Jauregui'},
Escuela13:{center:{lat:19.316909,lng:-99.241557},name:'Escuela Primaria Rubpen Darío'},
Escuela14:{center:{lat:19.317091,lng:-99.239100},name:'Escuela Secundaria #223'},
Escuela15:{center:{lat:19.317567,lng:-99.239239},name:'Escuela primaria Guadalupe Flores Alonso'},
Escuela16:{center:{lat:19.319167,lng:-99.237040},name:'Instituto Lowell'},
Escuela17:{center:{lat:19.320614,lng:-99.243810},name:'Escuela Primaria Cuauhtémoc'}
};

for(var i in points){
var circulito = new google.maps.Circle({
    strokeColor: '#96faf4',
    strokeOpacity: 0.3,
    strokeWeight: 2,
    fillColor: '#96faf4',
    fillOpacity: 0.15,
    map: map,
    center:points[i].center,
    radius: 250
});
}
for(var i in points){
  var marcadorescuela = new google.maps.Marker({
    position: points[i].center,
    map: map,
    animation: google.maps.Animation.DROP,
    draggable:false,
    title: points[i].name,
    size: new google.maps.Size(16, 16),
    icon: school
    });
}
markerewr.addListener('dragend',function(event){
    posmarker = this.getPosition().lat()+','+ this.getPosition().lng();
    var x = parseFloat(this.getPosition().lng());
    var y = parseFloat(this.getPosition().lat());
    <%
    con1 = Connection.getConnection();
    set1 = con1.createStatement();
    rs1 = set1.executeQuery("select * from mubicacion");
    j = 1;
    while (rs1.next()){
    %>
    document.getElementById('p<%= j %>').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-<%= Float.parseFloat(rs1.getString("Pos_y")) %>,2)+Math.pow(x+<%= Math.abs(Float.parseFloat(rs1.getString("Pos_x"))) %>,2))))+' Metros';            
    var pp<%= j %> = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.325494,2)+Math.pow(x+99.244269,2))));
    <% 
        j++;}
    %>
document.getElementById('e1').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.321423,2)+Math.pow(x+99.222791,2))))+' Metros';
document.getElementById('e2').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310934,2)+Math.pow(x+99.226053,2))))+' Metros';
document.getElementById('e3').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.311481,2)+Math.pow(x+99.229733,2))))+' Metros';
document.getElementById('e4').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310185,2)+Math.pow(x+99.230334,2))))+' Metros';
document.getElementById('e5').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.307350,2)+Math.pow(x+99.230634,2))))+' Metros';
document.getElementById('e6').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.306074,2)+Math.pow(x+99.233674,2))))+' Metros';
document.getElementById('e7').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310691,2)+Math.pow(x+99.244474,2))))+' Metros';
document.getElementById('e8').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.307930,2)+Math.pow(x+99.255987,2))))+' Metros';
document.getElementById('e9').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316711,2)+Math.pow(x+99.253804,2))))+' Metros';
document.getElementById('e10').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.315785,2)+Math.pow(x+99.249601,2))))+' Metros';
document.getElementById('e11').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316980,2)+Math.pow(x+99.248919,2))))+' Metros';
document.getElementById('e12').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316838,2)+Math.pow(x+99.243520,2))))+' Metros';
document.getElementById('e13').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316909,2)+Math.pow(x+99.241557,2))))+' Metros';
document.getElementById('e14').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.317091,2)+Math.pow(x+99.239100,2))))+' Metros';
document.getElementById('e15').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.317567,2)+Math.pow(x+99.239239,2))))+' Metros';
document.getElementById('e16').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.319167,2)+Math.pow(x+99.237040,2))))+' Metros';
document.getElementById('e17').value = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.320614,2)+Math.pow(x+99.243810,2))))+' Metros';
document.getElementById('px').value = x;
document.getElementById('py').value = y;
	var e1 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.321423,2)+Math.pow(x+99.222791,2))));
	var e2 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310934,2)+Math.pow(x+99.226053,2))));
	var e3 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.311481,2)+Math.pow(x+99.229733,2))));
	var e4 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310185,2)+Math.pow(x+99.230334,2))));
	var e5 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.307350,2)+Math.pow(x+99.230634,2))));
	var e6 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.306074,2)+Math.pow(x+99.233674,2))));
	var e7 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.310691,2)+Math.pow(x+99.244474,2))));
	var e8 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.307930,2)+Math.pow(x+99.255987,2))));
	var e9 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316711,2)+Math.pow(x+99.253804,2))));
	var e10 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.315785,2)+Math.pow(x+99.249601,2))));
	var e11 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316980,2)+Math.pow(x+99.248919,2))));
	var e12 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316838,2)+Math.pow(x+99.243520,2))));
	var e13 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.316909,2)+Math.pow(x+99.241557,2))));
	var e14 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.317091,2)+Math.pow(x+99.239100,2))));
	var e15 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.317567,2)+Math.pow(x+99.239239,2))));
	var e16 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.319167,2)+Math.pow(x+99.237040,2))));
	var e17 = Math.round(131486.9359*(Math.sqrt(Math.pow(y-19.320614,2)+Math.pow(x+99.243810,2))));
        var med = 0;
        var med2 = 0;
        if (pp1>med) {
            med = pp1;
        }
        <%
        for(int k = 2;k<i;k++){
        %>
        if(pp<%= k %><med){med = pp<%= i %>;}
        <%
        }
        %>    
        document.getElementById('pp').value = med;
        if (e1>med2) {
            med2=e1;
        }if (e2<med2) {
            med2=e2;
        }if (e3<med2) {
            med2=e3;
        }if (e4<med2) {
            med2=e4;
        }if (e5<med2) {
            med2=e5;
        }if (e6<med2) {
            med2=e6;
        }if (e7<med2) {
            med2=e7;
        }if (e8<med2) {
            med2=e8;
        }if (e9<med2) {
            med2=e9;
        }if (e10<med2) {
            med2=e10;
        }if (e11<med2) {
            med2=e11;
        }if (e12<med2) {
            med2=e12;
        }if (e13<med2) {
            med2=e13;
        }if (e14<med2) {
            med2=e14;
        }if (e15<med2) {
            med2=e15;
        }if (e16<med2) {
            med2=e16;
        }if (e17<med2) {
            med2=e17;
        }
        document.getElementById('ee').value = med2;
    });
        infoWindow = new google.maps.InfoWindow;
        }
      function handleLocationError(browserHasGeolocation, infoWindow, pos) {
        infoWindow.setPosition(pos);
        infoWindow.setContent(browserHasGeolocation ?
                              'Error: The Geolocation service failed.' :
                              'Error: Your browser doesn\'t support geolocation.');
        infoWindow.open(map);
      }
  </script>
  <script>
      function modelo(){
          $('#graph22').show(); $('#graph11').show();
          //obtengo datos
      var esc = document.getElementById('ee').value;  
      var pap = document.getElementById('pp').value;
      var cap = document.getElementById('cap').value;
      var ren = 0;
      if(document.getElementById('ren').value != "" && document.getElementById('ren').value != null && document.getElementById('ren').value != undefined){
          ren = document.getElementById('ren').value;
      }
      
      var dia = document.getElementById('datepicker').value.substring(3,5);
      var mes = document.getElementById('datepicker').value.substring(0,2);
      var año = document.getElementById('datepicker').value.substring(6,10);

    if (esc=="" || esc == null || pap == "" || pap==null || cap=="" || cap==null || dia==null || dia=="") {
    return false;
    }
        var ddia;//cuanto vale cada dia por la conversion de base 30 31 0 29 a decimal
      var ti;//tiempo en recuperar la inversion
      var luz = 452;//te lo va a descontar mensualmente
      var gas;//la suma de lo anterior
      var d;//evalua el modelo
      var r;//ganancia
      var f=0,j=0.0000000001,m,l,i,c=0,lon=1,ven=0;//f suma del modelo j fecha en decimal m nos ayuda a poner un limite de dias L es es primer for i segundo for
        //alert(cap);
        if (cap>0) {
          //alert(cap);
            ti = Math.round(0.325*(Math.pow(cap,0.32)));//tiempo en recuperar su inversion
            //alert(ti+' meses'); 
        }if (ren==0) {
            gas=luz * (ti/2);//gasto
          //  alert(gas+' gasto en '+ti+' meses');            
        }if (ren>0) {
            gas=(luz * (ti/2))+(ren*ti);
            //alert(gas+' gasto en '+ti+' meses'); 
        }
        
        if (esc<550 && pap>700) {
                   lon=10;
                   ven=15;
            }if (esc>600 && pap<650) {
                lon=-1;
                ven=3;
                }
                if (dia>0) {
            f=0;
            var counter = 0;
            var json = [];
            var json2 = [];
            for ( l = mes; l < 13 ; l++) {  
               // alert(mes);
                //alert(m);
                //alert(l);
                //todos estos if revisan la fecha para ver el numero de dias
                if (mes==2 && año%4==0) {
            ddia=1/29;
            m=29;
            }else if (mes==2 && año%4!=0) {
            ddia=1/28;
            m=28;
            }else if (mes===1 || mes==3 || mes==5 || mes==7 || mes==10 || mes==12) {
            ddia=1/31;
            m=31;
            }else{           
            ddia=1/30;
            m=30;
            }
            var o = 1;
            for ( i = dia; i <= m; i++) { 
                j= dia*ddia+mes*1;//fecha en decimal
               //alert(ddia+' y '+mes+' y '+dia+' y '+j)
               //evaluacion
              d =91.31*(Math.sin(((Math.PI)*(0.38*(j)-0.92))/180))+53.56*(Math.sin(((Math.PI)*(0.67*(j)+0.67))/180))+13.68*(Math.sin(((Math.PI)*(2.81*(j)-0.56))/180))+15.22*(Math.sin(((Math.PI)*(1.97*(j)+4.22))/180));     
              //suma
              d=d+1*(ven);
              c=c+10+lon;
              f =f+d;
              json.push({
                  'x':counter,
                  'y':f
              });
              json2.push({
                  'x':counter,
                  'y':d
              });
              dia++;
              o++;
              counter++;
              //alert(d+' y '+j);
                }
                dia=1;
                //alert(dia);
                mes++;
            }
        //alert(f);    
        }
        $("#graph").text("");
        new Morris.Line({
        element: 'graph',
        parseTime: false,
        xLabelMargin: 10,
        axes:true,
        data:json,
        preUnits:'$',
        xkey: 'x',
        ykeys: ['y'],
        pointSize:0,
        xLabels:'Días',
        labels: ['Ganancias','Días'],
        lineColors:['#58ACFA']
        });
        $("#graph2").text("");
        new Morris.Line({
        element: 'graph2',
        parseTime: false,
        xLabelMargin: 10,
        axes:true,
        preUnits:'#',
        pointSize:0,
        xLabels:'Días',
        data:json2,
        xkey: 'x',
        ykeys: ['y'],
        labels: ['Número de ventas de ventas','Días'],
        lineColors:['#FA5858']
        });
        f = (f*10.8)+c;//ganancia bruta
        r = f-gas;//diferencia
        //resultados
        document.getElementById('ti').value = 'En '+ti+' meses, recuperara su inversion';
        document.getElementById('pe').value = 'Tendra gastos de $'+gas+' en lo que resta del año';
        document.getElementById('gan').value = 'Tendra ganancias de $'+f+' en lo que resta del año';
        document.getElementById('dif').value = 'Su utilidad es $'+r;
    }
      
  </script>
  <br>
  <h2>2.- Llene los siguientes campos</h2>
  <div class="line"></div>
                <h3 style="margin-left: 20%;">Capital inicial :</h3>
                <input type="text" id="cap" min="01" max="99000000000000" style="margin-left: 30%; width: 40%;" name="capital" maxlength="12"  onkeypress="return validarPunto(event,this)">
		<br>
                <h3 style="margin-left: 20%;">¿Pagaría renta?</h3>
                <br>
                <p style="margin-left: 40%;"><input type="radio"  name="renta" onclick="document.getElementById('ren').disabled = false;  $('#ren').show(); $('#renTit').show();">Si
                <input type="radio" style="margin-left: 10%;" name="renta" onclick="document.getElementById('ren').disabled = true; $('#ren').hide(); $('#renTit').hide();">No</p>
                <div id="renTit">
                <br>
                 <h3 style="margin-left: 20%;" >Renta del local :</h3><input type="text" style="margin-left: 30%; width: 40%;" id="ren" min="00" max="100000000" name="Renta" maxlength="12" onkeypress="return validarPunto(event,this)" disabled="true">
                <br>
                </div>
		<br>
		<h3 style="margin-left: 20%;">Tiempo:</h3>
                                    <!-- Pido a Cesar que ponga en este espacio el coso con el que se pone el calendario mini :D -->
                <input type="text" style="margin-left: 30%; width: 40%;" id="datepicker" readonly="readonly"><br>
                <input type="submit" name="enviar" value="Generar Modelo" onclick="return modelo(); ">
		<br>
		<input type="reset"  name="borrar" value="Borrar">
                <br>
                <input type="text" class="analisis" style="margin-left: 20%; width: 70%; background: transparent; border: 0;" id="ti" readonly='readonly' >
                <br>
                <input type="text" class="analisis" style="margin-left: 20%; width: 70%; background: transparent; border: 0;" id="pe" readonly='readonly' >
                <br>
                <input type="text" class="analisis" style="margin-left: 20%; width: 70%; background: transparent; border: 0;" id="gan" readonly='readonly' >
                <br>
                <input type="text" class="analisis" style="margin-left: 20%; width: 70%; background: transparent; border: 0;" id="dif" readonly='readonly' >
                <div class="line"></div>
                <section id="graph11"><h1 style="margin-left: 10%; font-size: 40px;">Graficas</h1><br><h2 style="margin-left: 20%;">Ganancias</h2> </section>
                <br>
                <div id="graph"></div>
                <br>
                <h2 id="graph22" style="margin-left: 20%;">Ventas</h2>
                <br>
                <div id="graph2"></div>
            </div>
    </section>
        <script>
//Script para cargar el contenedor de la carga :vvvvv
            window.onload = function() {
		var contenedor = document.getElementById("contenedor_carga");
		contenedor.style.visibility = 'hidden';
		contenedor.style.opacity = '.5';
                 $('#ren').hide(); $('#renTit').hide();$('#graph11').hide();$('#graph22').hide();
		};
        </script>
  </body> 
</html>
