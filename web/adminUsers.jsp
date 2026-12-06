<%@page import="Controller.UserCommon.UserMethods"%>
<%@page contentType="text/html" pageEncoding="UTF-8" language="java"%>
<!DOCTYPE html>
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
        <title>Administrar Usuarios</title>
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" type="text/css" href="css/slidebarSimple1.css">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.1/css/all.css" integrity="sha384-50oBUHEmvpQ+1lW4y57PTFmhCaXp0ML5d60M1M7uH2+nqUivzIebhndOJK28anvf" crossorigin="anonymous">
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="js/logic.js"></script>
    </head>
    <style>
        body{
          background-color: #7386D5;
      }

    </style>
    <body onload="document.body.style.zoom='80%';" style="zoom:80%;">
        <script>
            window.onresize = function(e){
                return false;
            }
        </script>   
            <div class="side_body">
                <a class="a" style="color:white;">PAPER TO YOU</a>
		<div class="side">
                    <a href="adminIndex.jsp">Inicio<span><i class="fas fa-home"></i></span></a>
                        <a href="LogOut">Cerrar Sesión<span><i class="fas fa-sign-out-alt"></i></span></form></a>
		</div>
            </div>
        <br><br><br><br><br><br><br><br><br><br>
        <div style="width: 85%; background: white; padding: 10px; border-radius: 10px; margin: auto; margin-top: 25px; ">
        <section>
                    <input type="text" id="parameter" placeholder="Buscar..." onkeyup="searchUsers();">
	</section>
            <select id="typeUsers" onclick="searchUsers();" >
            <option>Todos los usuarios</option>
            <option>Usuarios comunes</option>
            <option>Administradores</option>
        </select>
            <br>
            <section id="table">
                </section>
        </div>
                <script>           
function searchUsers()
{   
    var type = document.getElementById("typeUsers").value;

    if(type=="Todos los usuarios"){
        type = "all";
    }
    else if(type == "Usuarios comunes"){
        type="Common";
    }
    else if(type == "Administradores"){
        type = "Admins";
    }
    var search = document.getElementById("parameter").value;
    
    getUser(search,type);
        
}

$(getUser());
        </script>
    </body>
</html>
