<%
if(request.getSession().getAttribute("activation").toString().isEmpty()){
response.sendRedirect("index.html");return;
}
if(request.getSession().getAttribute("activation").toString().equals("false")){
response.sendRedirect("index.html");return;
}
request.getSession().setAttribute("newp", "yes");
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Nueva Contraseña</title>
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"
        <link rel="styleshett" type="text/css" src="master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.1/css/all.css" integrity="sha384-50oBUHEmvpQ+1lW4y57PTFmhCaXp0ML5d60M1M7uH2+nqUivzIebhndOJK28anvf" crossorigin="anonymous">
        <link href="https://fonts.googleapis.com/css?family=Baloo|Baloo+Bhaina|Open+Sans|Roboto+Slab|Roboto:400,900" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="css/loginCSS.css">
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src='https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js'></script>
        <script src="https://www.google.com/recaptcha/api.js"></script>
        <script src="js/logic.js"></script>
        <script src="js/pw.js"></script>
        <script src="js/pwstrength.js"></script>
    </head>
    <body style="background: #7386D5;">
      <section style="width: 100%; text-align: center; align-items: center; align-content: center; alignment-baseline: central; top: 100px; ">  
          <form action='modifyPassword' method="post">  
          <div class="box box_bigger" style="top: 25%;margin-top: 10%;opacity: .9;">
            <h2>Nueva Contraseña</h2>
                
                <style>
                    .password-verdict{
                        color: black;
                    }
                </style>
                
                <div style="display: flex;">
                <div class="inputBox" style="width: 90%; align-content: center;">
                <input type="password" name="password" id="password" class="form-control " required="required" maxlength="40" onkeyup="encrypt();">
                <label>NUEVA CONTRASEÑA</label>
                </div>
                <input type='text' readonly="readonly" id="pp" name="pp" style="display: none; visibility: hidden;"><br><br>    
                <div style="width: 10%; height: 10%; float: right;">    
                <input type="image" src='img/view.png' onmouseover="document.getElementById('password').type='text';" onmouseout="document.getElementById('password').type='password';" onclick="eye();return false;" id="view" on>    <br>
                </div>
                </div>
                <br>                   
                <input type="submit" value="MODIFICAR"  id="send"> 
        </div>
        </form>
        </section>

    </body>
</html>