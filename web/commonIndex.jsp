<%-- 
    Document   : commonIndex
    Created on : 23-abr-2019, 20:07:56
    Author     : Mauricio
--%>
<%@page import="Controller.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8" language="java"%>
<!DOCTYPE html>
<%
//Mandar a la ******* al usuario que entre al link directamente    
try{
String username = request.getSession().getAttribute("id_user").toString();
if(username == null){
response.sendRedirect("login.html");
}}catch(Exception e){response.sendRedirect("login.html");}
int level = -1;
try{
level = Integer.parseInt(request.getSession().getAttribute("level").toString());
}catch(Exception e){}
if(level == -1){response.sendRedirect("login.html");return;}
if(level != 2){request.getSession().invalidate();response.sendRedirect("login.html");return;}
%>
<html>
    <head>
        <title>P2U</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
         <!-- Bootstrap CSS CDN -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.0/css/bootstrap.min.css" integrity="sha384-9gVQ4dYFwwWSjIDZnLEWnxCjeSWFphJiwGPXr1jddIhOegiu1FwO5qRGvFXOdJZ4" crossorigin="anonymous">
    <!-- Our Custom CSS -->
    <link rel="stylesheet" href="css/style3.css">
    <!-- Scrollbar Custom CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/malihu-custom-scrollbar-plugin/3.1.5/jquery.mCustomScrollbar.min.css">

    <!-- Font Awesome JS -->
    <script defer src="https://use.fontawesome.com/releases/v5.0.13/js/solid.js" integrity="sha384-tzzSw1/Vo+0N5UhStP3bvwWPq+uvzCMfrN1fEFe+xBmv1C/AtVX5K0uZtmcHitFZ" crossorigin="anonymous"></script>
    <script defer src="https://use.fontawesome.com/releases/v5.0.13/js/fontawesome.js" integrity="sha384-6OIrr52G08NpOFSZdxxz1xdNSndlD4vdcf/q2myIUVO0VsqaGHJsB0RaBE01VTOY" crossorigin="anonymous"></script>
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"
        <script src="img/https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="img/https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="img/https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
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
<!--El mejor CSS de tu vida :v-->
        <style type="text/css">
            ul,li{
                list-style: none;
		}
            #header{width: 500px;
		height: 300px;
            }
            .dos{
                margin-left: 5%;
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
                width: 450px; 

                float:right; 
            } 
            #principal{ 
                padding: 4 4 4 4px; 
                margin-right: 410px; 
            }
            #mensaje{
                border-color: white;
                background: #7386D5;
                transition: 1s all;
            }
            #menaje:hover{
                
            }
            #mensaje:focus{
                outline: none;
                background: white;
                color: black;
            }
            
            #enviar{
                border-color: white;
                background-color: #7386D5;
                color: #fff;
                transition: .6s all;
            }
            #enviar:hover{
                background-color: white;
                border-color: #7386D5;
                text-decoration: none;
                color: #000;
                transition: .6s all;
            }
            #enviar:focus{
                outline: none;
            }
            .reg_pro_input
{
    transition: .7s all;
}

.reg_pro_input:focus 
{
    outline: none;
    color: #fff;
    background-color: #7386D5;


}

.reg_pro_input:focus::placeholder 
{
    color: #fff;
}
.reg_pro_submit
{
    background-color: white;
    border-color: #7386D5;
    text-decoration: none;
    color: #7386D5;
    transition: .6s all;
}

.reg_pro_submit:hover
{
    background-color: #7386D5;
    color: #fff;
}

.reg_pro_submit:focus
{
    outline: none;
}

	</style>
        
            <div class="wrapper">
        <!-- Sidebar  -->
        <nav id="sidebar">
            <div id="dismiss">
                <i class="fas fa-arrow-left"></i>
            </div>

            <div class="sidebar-header">
                <h3>Chat</h3>
            </div>

            <ul class="list-unstyled components">
                 <li>
            <!--Div del chat-->
            <div id="chat_container">

<!--Div donde va el textarea de los menajes-->
        <div id=header> </div>
<!--Div del área de los mensajes-->
                <div id="msg" style="width:90%; height:225px; border:1px;  border-radius: 5px; overflow-x: hidden; position: absolute; overflow-y: auto;  left: 5%; top: 15%;" onmouseover="bb()" onmouseout="nobb()"></div>
        
                <textarea name="mensaje" id="mensaje" maxlength="200" cols="50" rows="5" style="width: 80%; height: 100px; min-height: 100px; max-height: 100px; top: 55%; position: absolute;left: 10%" onkeypress="if(event.keyCode==13){enviar_insert();return false;}"></textarea><br>
                <input type="button" name="enviar" id="enviar" onclick="enviar_insert();"  style="margin-left: 10%; margin-right: 10%; width: 80%; border: 5px;"id="enviar" value="Enviar"> 

<!--Listas con las imágenes de cada emoticono-->

<section id="emojis" style="float: left;">
<br>
                    <li class="dos"><img align="right" onclick="emote(1)" vspace="5" hspace="10" src="img/Emoticonos/angry.png"><img align="right" onclick="emote(2)" vspace="5" hspace="10" src="img/Emoticonos/angry-1.png"><img align="right" onclick="emote(4)" vspace="5" hspace="10" src="img/Emoticonos/bored-1.png"><img align="right" onclick="emote(5)" vspace="5" hspace="10" src="img/Emoticonos/crying.png"><img align="right" onclick="emote(6)" vspace="5" hspace="10" src="img/Emoticonos/crying-1.png">
                    <img align="right" onclick="emote(7)" vspace="5" hspace="10" src="img/Emoticonos/embarrassed.png"><img align="right" onclick="emote(8)" vspace="5" hspace="10" src="img/Emoticonos/emoticons.png"><img align="right" onclick="emote(9)" vspace="5" hspace="10" src="img/Emoticonos/happy.png"></li>

<br>

                    <li class="dos"><img align="right" onclick="emote(10)" vspace="5" hspace="10" src="img/Emoticonos/happy-1.png"><img align="right" onclick="emote(11)" vspace="5" hspace="10" src="img/Emoticonos/happy-2.png"><img align="right" onclick="emote(12)" vspace="5" hspace="10" src="img/Emoticonos/happy-3.png"><img align="right" onclick="emote(13)" vspace="5" hspace="10" src="img/Emoticonos/happy-4.png"><img align="right" onclick="emote(14)" vspace="5" hspace="10" src="img/Emoticonos/ill.png"><img align="right" onclick="emote(15)" vspace="5" hspace="10" src="img/Emoticonos/in-love.png">
                    <img align="right" onclick="emote(16)" vspace="5" hspace="10" src="img/Emoticonos/kissing.png"><img align="right" onclick="emote(17)" vspace="5" hspace="10" src="img/Emoticonos/mad.png"><img align="right" onclick="emote(18)" vspace="5" hspace="10" src="img/Emoticonos/nerd.png"></li>

<br>

                    <li class="dos"><img align="right" onclick="emote(19)" vspace="5" hspace="10" src="img/Emoticonos/ninja.png"><img align="right" onclick="emote(20)" vspace="5" hspace="10" src="img/Emoticonos/quiet.png"><img align="right" onclick="emote(21)" vspace="5" hspace="10" src="img/Emoticonos/sad.png"><img align="right" onclick="emote(22)" vspace="5" hspace="10" src="img/Emoticonos/secret.png"><img align="right" onclick="emote(23)" vspace="5" hspace="10" src="img/Emoticonos/smart.png"><img align="right" onclick="emote(24)" vspace="5" hspace="10" src="img/Emoticonos/smile.png">
                    <img align="right" onclick="emote(25)" vspace="5" hspace="10" src="img/Emoticonos/smiling.png"><img align="right" onclick="emote(26)" vspace="5" hspace="10" src="img/Emoticonos/surprised.png"><img align="right" onclick="emote(27)" vspace="5" hspace="10" src="img/Emoticonos/surprised-1.png"></li>
<br>
                    <li class="dos"><img align="right" onclick="emote(28)" vspace="5" hspace="10" src="img/Emoticonos/suspicious.png"><img align="right" onclick="emote(29)" vspace="5" hspace="10" src="img/Emoticonos/suspicious-1.png"><img align="right" onclick="emote(30)" vspace="5" hspace="10" src="img/Emoticonos/tongue-out.png"><img align="right" onclick="emote(31)" vspace="5" hspace="10" src="img/Emoticonos/tongue-out-1.png"><img align="right" onclick="emote(32)" vspace="5" hspace="10" src="img/Emoticonos/unhappy.png"><img align="right" onclick="emote(33)" vspace="5" hspace="10" src="img/Emoticonos/wink.png"></li>
</section>                    
                
                </div>
            </li> 
            </ul>
            </div>
            
   

        </nav>

        <!-- Page Content  -->
        <div id="content">

            <nav class="navbar navbar-expand-lg navbar-light bg-light">
                <div class="container-fluid">

                    <button type="button" id="sidebarCollapse" class="btn btn-info">
                        <i class="fas fa-align-left"></i>
                        <span>Chat</span>
                    </button>
                    <button class="btn btn-dark d-inline-block d-lg-none ml-auto" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <i class="fas fa-align-justify"></i>
                    </button>

                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <ul class="nav navbar-nav ml-auto">
                            <li class="nav-item active">
                                <a class="nav-link" href="commonChangePassword.jsp" style="color:#fff;background-color:#7386D5;border-radius: 10px;">Cambiar Contraseña</a>
                            </li>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <li class="nav-item active">
                                <a class="nav-link" href="index.html" style="color:#fff;background-color:#7386D5;border-radius: 10px;">Cerrar Sesion</a>
                            </li>
                        </ul>
                    </div>
                </div
                >
            </nav>
<style>
                    .projectContainer
                    {
                        width: 100%;
                        padding-left: 5%;
                        height: 110px; 
                        display: flex;
                        transition: .6s all;
                    }
                    .projectContainer:hover
                    {
                        background-color: #7386D5;
                    }
                    .projectName
                    {
                        width: 100%;
                        background: transparent;
                        font-size: 90px;
                        top:0px;
                        height: 90%; 
                        border: 0px;
                        color: black;
                        display: flex;
                        transition: .4s all;
                    }
                    .projectContainer:hover input[class="projectName"] {
                         
                        color: white;
                        
                    }
                    
                    .projectContainer:hover h3[class="neg"] {
                         
                        color: white;
                        
                    }
                    .btn_eli{
                        height: 30%;
                        margin-top: 45%;
                        width: 100%;
                        display: flex;
                        transform: translate(20px,25%);
                        background: transparent;
                        border: 3;
                        padding: 3px;
                        border-color: #7386D5;
                        transition: .6s all;
                    }
                    .btn_eli:hover{
                        
                        background: white;
                        color: black;
                    }
                    .projectContainer:hover input[class="btn_eli"] {
                         
                        background-color: white;
                        
                    }
                    
                </style>
            <h2>Mis Negocios</h2>
            <form action=""></form>
        <%
        java.sql.Connection con = Connection.getConnection();
        java.sql.Statement set = con.createStatement();
        java.sql.Statement set1 = con.createStatement();
        java.sql.ResultSet rs1 = set1.executeQuery("select * from musuario");
        while(rs1.next()){
            if(rs1.getInt("Id_use")==Integer.parseInt(request.getSession().getAttribute("id_user").toString())){
                request.getSession().setAttribute("qDeals", rs1.getInt("Can_neg"));
            }
        }
        int id_user = Integer.parseInt(request.getSession().getAttribute("id_user").toString());
        if(Integer.parseInt(session.getAttribute("qDeals").toString())==0){
        %>
        <br><br><br>
        <div>
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        </div>
        <br><br><br>
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        <br><br><br>
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        <br><br><br>
        <%
        }
        else if(Integer.parseInt(session.getAttribute("qDeals").toString())==1){
        int id_neg = 0;
        String name = "";
        java.sql.ResultSet rs = set.executeQuery("select * from dnegocio where id_use = "+id_user);
        while (rs.next()){
        String n = new String(rs.getString("Nom_neg").getBytes(),"UTF-8");
        id_neg = rs.getInt("Id_neg");
        name = n;
        }
        
                %>
                
        <br><br><br>
           
                    
        <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name %>" onclick="<% request.getSession().setAttribute("id_neg", id_neg); %>"></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name %>">
                <input value="Eliminar" type="submit" class="btn_eli" onclick="<% request.getSession().setAttribute("id_neg", id_neg); %>"><input type="text" name="name" id="name1" value="<%= name%>" hidden="return true">
            </form>
 
        </section>
                
        <br><br><br>    
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        <br><br><br>
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        <br><br><br>
        <%
        }
        else if(Integer.parseInt(session.getAttribute("qDeals").toString())==2){
        int [] id_neg  = new int[2]; 
        String [] name = new String[2];
        java.sql.ResultSet rs = set.executeQuery("select * from dnegocio where id_use = "+id_user);
        int j = 0;
        while (rs.next()){
        id_neg[j] = rs.getInt("Id_neg");
        String n = new String(rs.getString("Nom_neg").getBytes(),"UTF-8");
        name[j] = n;
        j++;
        }
    
    
                %>
        
            
        <br><br><br>
        <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name[0] %>" ></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name[0] %>">
                <input value="Eliminar" type="submit" class="btn_eli"><input type="text" name="name" id="name1" value="<%= name[0]%>" hidden="return true">
            </form>
 
        </section>
            <br><br><br>
        <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name[1] %>"></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name[1] %>">
                <input value="Eliminar" type="submit" class="btn_eli"><input type="text" name="name" id="name1" value="<%= name[1]%>" hidden="return true">
            </form>
 
        </section>
            <br><br><br>
            <form action="newDeal" method="post">
                <input type="text" placeholder="Nombre del negocio" class="reg_pro_input" name="name">
                <input type="submit" class="reg_pro_submit" value="Crear Negocio">
            </form>
        <%
        }
        else if(Integer.parseInt(session.getAttribute("qDeals").toString())==3){
        int [] id_neg  = new int[3]; 
        String [] name = new String[3];
        java.sql.ResultSet rs = set.executeQuery("select * from dnegocio where id_use = "+id_user);
        int j = 0;
        while (rs.next()){
        id_neg[j] = rs.getInt("Id_neg");
        String n = new String(rs.getString("Nom_neg").getBytes(),"UTF-8");
        name[j] = n;
        j++;
        }
    
    
    
        %>
        <br><br><br>
            <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name[0] %>"></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name[0] %>">
                <input value="Eliminar" type="submit" class="btn_eli" ><input type="text" name="name" id="name1" value="<%= name[0]%>" hidden="return true">
            </form>
 
        </section>
            <br><br><br>
            <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name[1] %>" ></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name[1] %>">
                <input value="Eliminar" type="submit" class="btn_eli" ><input type="text" name="name" id="name1" value="<%= name[1]%>" hidden="return true">
            </form>
 
        </section>
            <br><br><br>
            <section class="projectContainer">
            <h3 class="neg">Negocio:</h3>
            &nbsp&nbsp&nbsp
            <form action="userInventory.jsp" method="post">  
                <h1><input class="projectName" type="submit" name="name" value="<%= name[2] %>" ></h1>
            </form>
            &nbsp&nbsp&nbsp
            
            <form action="deleteDeal" method="post" name="<%= name[2] %>">
                <input value="Eliminar" type="submit" class="btn_eli" ><input type="text" name="name" id="name1" value="<%= name[2]%>" hidden="return true">
            </form>
 
        </section>
            <br><br><br>
        <%
        }
        %>
            <div class="line"></div>
    </div>

    <div class="overlay"></div>

        <!-- Popper.JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.0/umd/popper.min.js" integrity="sha384-cs/chFZiN24E4KMATLdqdvsezGxaGsi4hLGOzlXwp5UZB1LY//20VyM2taTB4QvJ" crossorigin="anonymous"></script>
    <!-- Bootstrap JS -->
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.0/js/bootstrap.min.js" integrity="sha384-uefMccjFJAIv6A+rW+L4AHf99KvxDjWSu1z9VI8SKNVmz4sk7buKt/6v9KI65qnm" crossorigin="anonymous"></script>
    <!-- jQuery Custom Scroller CDN -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/malihu-custom-scrollbar-plugin/3.1.5/jquery.mCustomScrollbar.concat.min.js"></script>

    <script type="text/javascript">
        $(document).ready(function () {
            $("#sidebar").mCustomScrollbar({
                theme: "minimal"
            });

            $('#dismiss, .overlay').on('click', function () {
                $('#sidebar').removeClass('active');
                $('.overlay').removeClass('active');
            });

            $('#sidebarCollapse').on('click', function () {
                $('#sidebar').addClass('active');
                $('.overlay').addClass('active');
                $('.collapse.in').toggleClass('in');
                $('a[aria-expanded=true]').attr('aria-expanded', 'false');
            });
        });
    </script>
          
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
