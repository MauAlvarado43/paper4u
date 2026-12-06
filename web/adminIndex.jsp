<%--
    Document   : adminIndex
    Created on : 23-abr-2019, 20:07:43
    Author     : Mauricio
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" language="java"%>
<%
try{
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
if(request.getSession().getAttribute("id_user").toString().isEmpty()){
response.sendRedirect("login.html");return;
}
if(level == -1){response.sendRedirect("login.html");return;}
if(level != 1){request.getSession().invalidate();response.sendRedirect("login.html");return;}
%>
        <title>Administrador</title>
        <meta charset="UTF-8">
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" type="text/css" href="css/slidebarSimple1.css">
        
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.1/css/all.css" integrity="sha384-50oBUHEmvpQ+1lW4y57PTFmhCaXp0ML5d60M1M7uH2+nqUivzIebhndOJK28anvf" crossorigin="anonymous">
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src='https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js'></script>
	<script>
		var xd = false;
//bb y no bb son para que al poner el mouse en el div no se recargue este
		function bb(){
			xd=true;
		}
		function nobb(){
			xd=false;
		}
//Limpia el textarea del mensaje
		function limpiar_datos(){
			document.getElementById("mensaje").value="";
		}
//Envía al php los datos del mensaje
		function enviar_insert(){
                    var mgs = document.getElementById("mensaje").value;
                    var parametros = {
                        "id_user" : <%= request.getSession().getAttribute("id_user").toString() %>,
			"message" : mgs,
			"pconsulta" : "consulta"
			};
                    $.ajax({
                        data: parametros,
                        url: "http://localhost:8010/PHPP2U/chatAdmin.php",
                        type: "POST",
                    });
                    mostrar();
                    limpiar_datos();	
		}
//Guardar el emoticono  
		function emote(path){
			var paths = "[1]."+path.toString();
			var parametros = {
                            "id_user" : <%= request.getSession().getAttribute("id_user").toString() %>,
                            "path" : paths,
                            "pconsulta" : "emoticono"
			};
                        $.ajax({
                            data: parametros,
                            url: "http://localhost:8010/PHPP2U/chatAdmin.php",
                            type: "POST",
                        });
			mostrar();
                    limpiar_datos();
		}
                
		setInterval("mostrar()",300);
		mostrar();
                
		function mostrar(){
                    var parametrosS = {
                        "pconsulta":"mostrar_mensajess"
                    };
                    $.ajax({
                        data: parametrosS,
                        url: "http://localhost:8010/PHPP2U/chat.php",
                    type: "POST",
                    beforesend : function(){},
                    success: function(response){
                        document.getElementById("msg").innerHTML=response;	
                        if(xd==false){
                            var abajo = $("#msg").prop('scrollHeight');
                            $("#msg").scrollTop(abajo);
                        }
                    }
                    });
                }
        </script>
        <body>
            <div class="side_body">
                <a class="a" style="color:white;">PAPER TO YOU</a>
		<div class="side">
                    <a href="adminZones.jsp">Mapa<span><i class="fas fa-map-marked-alt"></i></span></a>
			<a href="adminUsers.jsp">Usuarios<span><i class="fas fa-address-book"></i></span></a>
                        <a href="adminChangePassword.jsp">Cambiar Contraseña<span><i class="fas fa-key"></i></span></a>
                        <a href="LogOut">Cerrar Sesión<span><i class="fas fa-sign-out-alt"></i></span></form></a>
		</div>
            </div>
        <style type='text/css'>
            *{
                font-family: 'Poppins', sans-serif;
            }
            body
            {
                background: #7386D5;
            }
            ul,li{
                list-style: none;
		}
            #header{width: 400px;
		height: 375px;
            }
            .dos{
		text-decoration: none;
		padding: 1px 2px;
		display: block;
            }
            .uno > .dos{
		float: left;
            }
            .dos li a {
		background-color: #434343;
            }
            #header li ul {
		display: none;
		position: absolute;
            }
            
            #msg{ 
                width: 250px;
                left: 75px;
            } 
            #principal{ 
                padding: 4 4 4 4px; 
                margin-right: 410px; 
            }
            #emojis
            {
                width: 60%;
                height: 140px;
                border-radius: 10px;
                background: white;
                margin-left: 20%;
            }
            #mensaje{
                width: 70%;
                margin-left: 15%;
                margin-right: 15%;
            }
            #enviar{
                width: 20%;
                margin-left: 40%;
                margin-top: 10px;
                margin-bottom: 10px;
            }
	</style>
        <!--Cuerpo del index-->
<!--Div del chat-->
<div style="width: 400px; background: white; padding: 0px; border-radius: 10px; margin-left: 37%; margin-top: 25px; ">
    <center><h2>Chat del administrador</h2></center>
                <!--Div del área de los mensajes--> 
                <div id="msg" style="width:250px; min-height:320px; max-height: 320px; min-width: 250px; max-width: 250px; border:1px; padding:12px; border-radius: 5px; overflow-x: hidden; position: relative; overflow-y: auto;" onmouseover="bb()" onmouseout="nobb()"></div>
<!--Div donde va el textarea de los menajes-->
		<div id=header> 
                    <br>
                    <textarea name="mensaje" id="mensaje" maxlength="200" cols="50" rows="5" size="250" onkeypress="if(event.keyCode==13){enviar_insert();return false;}"></textarea>
                    <br>
                    <input type="button" name="enviar" onclick="enviar_insert();" id="enviar" value="Enviar"> 

<!--Listas con las imágenes de cada emoticono-->
<section id="emojis">
<br>
                    <ul class="uno"><li class="dos"><img align="right" onclick="emote(1)" vspace="5" hspace="10" src="img/Emoticonos/angry.png"><img align="right" onclick="emote(2)" vspace="5" hspace="10" src="img/Emoticonos/angry-1.png"><img align="right" onclick="emote(3)" vspace="5" hspace="10" src="img/Emoticonos/bored.png"><img align="right" onclick="emote(4)" vspace="5" hspace="10" src="img/Emoticonos/bored-1.png"><img align="right" onclick="emote(5)" vspace="5" hspace="10" src="img/Emoticonos/crying.png"><img align="right" onclick="emote(6)" vspace="5" hspace="10" src="img/Emoticonos/crying-1.png">
                    <img align="right" onclick="emote(7)" vspace="5" hspace="10" src="img/Emoticonos/embarrassed.png"><img align="right" onclick="emote(8)" vspace="5" hspace="10" src="img/Emoticonos/emoticons.png"><img align="right" onclick="emote(9)" vspace="5" hspace="10" src="img/Emoticonos/happy.png"></li></ul>

<br>

                    <ul class="uno"><li class="dos"><img align="right" onclick="emote(10)" vspace="5" hspace="10" src="img/Emoticonos/happy-1.png"><img align="right" onclick="emote(11)" vspace="5" hspace="10" src="img/Emoticonos/happy-2.png"><img align="right" onclick="emote(12)" vspace="5" hspace="10" src="img/Emoticonos/happy-3.png"><img align="right" onclick="emote(13)" vspace="5" hspace="10" src="img/Emoticonos/happy-4.png"><img align="right" onclick="emote(14)" vspace="5" hspace="10" src="img/Emoticonos/ill.png"><img align="right" onclick="emote(15)" vspace="5" hspace="10" src="img/Emoticonos/in-love.png">
                    <img align="right" onclick="emote(16)" vspace="5" hspace="10" src="img/Emoticonos/kissing.png"><img align="right" onclick="emote(17)" vspace="5" hspace="10" src="img/Emoticonos/mad.png"><img align="right" onclick="emote(18)" vspace="5" hspace="10" src="img/Emoticonos/nerd.png"></li></ul>

<br>

                    <ul class="uno"><li class="dos"><img align="right" onclick="emote(19)" vspace="5" hspace="10" src="img/Emoticonos/ninja.png"><img align="right" onclick="emote(20)" vspace="5" hspace="10" src="img/Emoticonos/quiet.png"><img align="right" onclick="emote(21)" vspace="5" hspace="10" src="img/Emoticonos/sad.png"><img align="right" onclick="emote(22)" vspace="5" hspace="10" src="img/Emoticonos/secret.png"><img align="right" onclick="emote(23)" vspace="5" hspace="10" src="img/Emoticonos/smart.png"><img align="right" onclick="emote(24)" vspace="5" hspace="10" src="img/Emoticonos/smile.png">
                    <img align="right" onclick="emote(25)" vspace="5" hspace="10" src="img/Emoticonos/smiling.png"><img align="right" onclick="emote(26)" vspace="5" hspace="10" src="img/Emoticonos/surprised.png"><img align="right" onclick="emote(27)" vspace="5" hspace="10" src="img/Emoticonos/surprised-1.png"></li></ul>
<br>
                    <ul class="uno"><li class="dos"><img align="right" onclick="emote(28)" vspace="5" hspace="10" src="img/Emoticonos/suspicious.png"><img align="right" onclick="emote(29)" vspace="5" hspace="10" src="img/Emoticonos/suspicious-1.png"><img align="right" onclick="emote(30)" vspace="5" hspace="10" src="img/Emoticonos/tongue-out.png"><img align="right" onclick="emote(31)" vspace="5" hspace="10" src="img/Emoticonos/tongue-out-1.png"><img align="right" onclick="emote(32)" vspace="5" hspace="10" src="img/Emoticonos/unhappy.png"><img align="right" onclick="emote(33)" vspace="5" hspace="10" src="img/Emoticonos/wink.png"></li></ul>
</section> 
                </div>
            </div>
        
        
        <script>
//Script para cargar el contenedor de la carga :vvvvv
            window.onload = function() {
		var contenedor = document.getElementById("contenedor_carga");
		contenedor.style.visibility = 'hidden';
		contenedor.style.opacity = '.5';
		};
        </script>
        
    </body>
</html>
<%
}catch(Exception e){
response.sendRedirect("index.html");return;
}
%>