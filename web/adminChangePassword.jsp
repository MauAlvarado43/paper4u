<%-- 
    Document   : commonChangePassword
    Created on : 23-abr-2019, 20:30:50
    Author     : Mauricio
--%>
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
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Cambiar Contraseña</title>
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" type="text/css" href="css/slidebarSimple1.css">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.1/css/all.css" integrity="sha384-50oBUHEmvpQ+1lW4y57PTFmhCaXp0ML5d60M1M7uH2+nqUivzIebhndOJK28anvf" crossorigin="anonymous">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="js/logic.js"></script>
        <script src="js/pw.js"></script>
        <script src="js/pwstrength.js"></script>
    </head>
    <script>

function modifyPN(){
    $.ajax({
         url: "http://localhost:8010/PHPP2U/commonPassword.php",
         type: "POST",
         async: false,
         data:{
             password: document.getElementById("oldp").value,
             newp: document.getElementById("newp").value,
             user: <%= username %>
         },
         success:function(response){
             alert(response);
             if(response=="Contraseña modificada, inicia sesión"){
                 location.href ="index.html";
             }
         }
    });
}
    </script>
    <body style="background-color: #7386D5;">
            <div class="side_body">
                <a class="a" style="color:white;">PAPER TO YOU</a>
		<div class="side">
                    <a href="adminIndex.jsp">Inicio<span><i class="fas fa-home"></i></span></a>
                        <a href="LogOut">Cerrar Sesión<span><i class="fas fa-sign-out-alt"></i></span></form></a>
		</div>
            </div>
                    <section style="width: 100%; text-align: center; align-items: center; align-content: center; alignment-baseline: central; top: 100px; ">
	 	<!--<section style="background-color: rgb(255,255,255, .3); width: 40%; height: 100%; text-align: center; margin-left: 30%; margin-right: 30%; padding-left: 30px; padding-right: 30px; padding-bottom: 40px; margin-top: 80px; display: block; border-radius: 1em;">
	 		</section>-->

            <div class="box box_bigger" style="top: 25%;margin-top: 10%;opacity: .8;">
            <h2>Modificar Contraseña</h2>
                
                <style>
                    .password-verdict{
                        color: black;
                    }
                </style>
                
                <div style="display: flex;">
                <div class="inputBox" style="width: 90%; align-content: center;">
                <input type="password" name="password" id="oldp" class="form-control " required="required" maxlength="40">
                <label>CONTRASEÑA ACTUAL</label>
                </div>
                </div>
                <br>
                <div style="display: flex;">
                <div class="inputBox" style="width: 90%; align-content: center;">
                <input type="password" name="password" id="newp" class="form-control " required="required" maxlength="40">
                <label>CONTRASEÑA NUEVA</label>
                </div>
                    
                <div style="width: 10%; height: 10%; float: right;">    
                <input type="image" src='img/view.png' onmouseover="document.getElementById('newp').type='text';" onmouseout="document.getElementById('newp').type='password';" onclick="eye();return false;" id="view" on>    <br>
                </div>
                </div>
                <br>                   
                <input type="submit" value="MODIFICAR"  id="send" onclick="modifyPN();"> 
        </div>
        </section>
    </body>
</html>
