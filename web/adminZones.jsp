<%-- 
    Document   : adminZones
    Created on : 07-may-2019, 11:38:58
    Author     : Mauricio
--%>
<%@page import="Controller.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
//Mandar a la ******* al usuario que entre al link directamente
String username = null;
try{
username = request.getSession().getAttribute("id_user").toString();
}catch(Exception e){
response.sendRedirect("login.html");return;
}   
if(username == null){
response.sendRedirect("login.html");return;
}
int level = -1;
try{
level = Integer.parseInt(request.getSession().getAttribute("level").toString());
}catch(Exception e){
response.sendRedirect("login.html");return;
}
if(level == -1){response.sendRedirect("login.html");return;}
if(level != 1){request.getSession().invalidate();response.sendRedirect("login.html");return;}
%>
<html>
<head> 
  <title>Ubicaciones</title>
  <meta charset='UTF-8'>
  <link rel="shortcut icon" href="./img/logo (2).png">
        <link rel="stylesheet" type="text/css" href="css/slidebarSimple.css">
  <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.1/css/all.css" integrity="sha384-50oBUHEmvpQ+1lW4y57PTFmhCaXp0ML5d60M1M7uH2+nqUivzIebhndOJK28anvf" crossorigin="anonymous">
  <meta name='viewport' name='viewport' content='target-densitydpi=device-dpi, initial-scale=1.0, user-scalable=no'>
  <title>Maps JavaScript API</title>
  <script src='https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js'></script>
  <script src="js/logic.js"></script>
  <style>
      body{
          background-color: #7386D5;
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
      html, body {
      }
  </style> 
</head>  
  <body>
            <div class="side_body">
                <a class="a" style="color:#fff;">PAPER TO YOU</a><br>
		<div class="side">
                <a href="adminIndex.jsp">Inicio<span><i class="fas fa-home"></i></span></a>
                <a href="LogOut">Cerrar Sesión<span><i class="fas fa-sign-out-alt"></i></span></form></a>
		</div>
            </div>
            <br>
        <div style="background: white; position: flex; width: 60%;padding-left: 5%; padding-right: 5%; padding-top: 5%; padding-bottom: 5%; margin-left: 15%; background-color: white; margin-top: 3%;"> 
        <div id ='map' style="position: fixed;"> </div> 
        
        <h4 hidden="return true">px: <input type='text' id='px' readonly='readonly'> py: <input type='text' id='py' readonly='readonly'></h4>
        </div>
  <script src='https://maps.googleapis.com/maps/api/js?key=TU_GOOGLE_MAPS_KEY&callback=initMap' async defer></script>
  <script>
      document.onkeydown = function (event) {
        event = (event || window.event);
        if (event.keyCode == 187) {
            return false;
        }
        else if(event.keyCode == 189)
          {return false;}
    }
    function disableScroll(){  
    var x = window.scrollX;
    var y = window.scrollY;
    window.onscroll = function(){ window.scrollTo(x, y) };
}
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

    <%
    java.sql.Connection con = Connection.getConnection();
    java.sql.Statement set = con.createStatement();
    java.sql.ResultSet rs = set.executeQuery("select * from mubicacion");
    int i = 1;
    while (rs.next()){
    %>
    var papeleria<%=i%> = new google.maps.Marker({
    position: {lat:<%= Float.parseFloat(rs.getString("Pos_y")) %>,lng:<%= Float.parseFloat(rs.getString("Pos_x")) %>},
    map: map,
    animation: google.maps.Animation.DROP,
    draggable:true,
    title:'<%= rs.getString("Des_ubi") %>',
    size: new google.maps.Size(15, 20),
    icon: ubicate
    });  
    google.maps.event.addListener(papeleria<%= i %>,'dragend',function(event) {
     updateZone(parseFloat(this.getPosition().lng()),parseFloat(this.getPosition().lat()),this.getTitle());
     document.getElementById('px').value = parseFloat(this.getPosition().lng());
     document.getElementById('py').value = parseFloat(this.getPosition().lat());
     });
    google.maps.event.addListener(papeleria<%= i %>,'dblclick',function(event){
        this.setMap(null);
        deleteZone(this.getTitle());
    });
    <%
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
             map.addListener('click', function(e) {
                    placeMarkerAndPanTo(e.latLng, map);});
                    infoWindow = new google.maps.InfoWindow;
        infoWindow = new google.maps.InfoWindow;
        }
        function placeMarkerAndPanTo(latLng, map) {
                    var image = 'img/icono.png';
                    var dsp = prompt('Ingrese el nombre de la papelería');
                    if(dsp==null){}
                    else{
                    var marker = new google.maps.Marker({
                    position: latLng,
                    draggable:true,
                    title:dsp,
                    icon:image,
                    map: map
                    });
                    var x = latLng.lng();
                    var y = latLng.lat();
                    saveZone(x,y,dsp);
                    google.maps.event.addListener(marker,'dragend',function(event) {
                    updateZone(parseFloat(this.getPosition().lng()),parseFloat(this.getPosition().lat()),this.getTitle());
                    document.getElementById('px').value = parseFloat(this.getPosition().lng());
                    document.getElementById('py').value = parseFloat(this.getPosition().lat());
                    });
                    google.maps.event.addListener(marker,'dblclick',function(event){
                    this.setMap(null);
                    deleteZone(this.getTitle());
                    });
                }
                }
      function handleLocationError(browserHasGeolocation, infoWindow, pos) {
        infoWindow.setPosition(pos);
        infoWindow.setContent(browserHasGeolocation ?
                              'Error: The Geolocation service failed.' :
                              'Error: Your browser doesn\'t support geolocation.');
        infoWindow.open(map);
      }
  </script>

  </body> 
</html>