<%@page import="Controller.Validate"%>
<%@page import="javax.mail.Transport"%>
<%@page import="java.util.Date"%>
<%@page import="javax.mail.internet.MimeMessage"%>
<%@page import="javax.mail.internet.InternetAddress"%>
<%@page import="javax.mail.Message"%>
<%@page import="javax.mail.Session"%>
<%@page import="Controller.Email"%>
<%@page import="java.util.Properties"%>
<%@page import="Controller.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8" language="java"%>
<!DOCTYPE html>
<%
String username = request.getParameter("user");
if(username == null){
response.sendRedirect("index.html");return;
}
%>
<html>
    <head>
        <title>Verificación</title>
        <meta charset="UTF-8">
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="js/logic.js"></script>
    </head>
    <body style="background: #7386D5;">
        <script>
    <%
        if(request.getParameter("email").isEmpty()){
        response.sendRedirect("index.html");return;
        }
        if(request.getParameter("password").isEmpty()){
        response.sendRedirect("index.html");return;
        }
        if(request.getParameter("user").isEmpty()){
        response.sendRedirect("index.html");return;
        }
         if(request.getParameter("pp").isEmpty()){
        response.sendRedirect("index.html");return;
        }
        Validate v = new Validate();
        if(v.text(request.getParameter("user"))==false){response.sendRedirect("register.html");return;}
            request.getSession().setAttribute("password", request.getParameter("pp"));
//Me reclamo como inferior a mauricio y aqui dejo el código de lo que se debe obtener para hacer lo de enviar correo. NO SE USAR XHAMPP
            String correoAdmin1 = "oxxoalvarado@gmail.com";
            Email codex = new Email();
            String code = codex.randomString();
            request.getSession().setAttribute("code", code);
            request.getSession().setAttribute("activation", "false");
            String email = request.getParameter("email");
        try{ 
//Cosas del envío de correo
            String host ="smtp.gmail.com" ; 
            String correoCompania = "hypersoftcode@gmail.com";
            String passCompania = System.getenv("MAIL_PASS");
                    email = email.replace("<", "");
                    email = email.replace(">", "");
                    email = email.replace("'", "");
                    email = email.replace("\'", "");
                    email = email.replace("\"", "");
                    email = email.replace("{", "");
                    email = email.replace("}", "");
                    email = email.replace("[", "");
                    email = email.replace("]", "");
                    email = email.replace("drop", "");
                    email = email.replace("delete", "");
                    email = email.replace("insert", "");
                    email = email.replace("update", "");
                    email = email.replace("from", "");
                    email = email.replace("*", "");
                    email = email.replace("=", "");
                    email = email.replace("database", "");
                    email = email.replace("and", "");
                    email = email.replace("or", "");
//Asunto y mensaje del correo enviado :p
            String subject = "Confirmación de creación de cuenta en HyperSoftCode II";
            String messageText = "He aquí el código de verificación para verificar su cuenta, por favor ingreselo en nuestra página: \n"+code;
            boolean sessionDebug = false;

            Properties props = System.getProperties();

            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", host);
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.required", "true");

            java.security.Security.addProvider(new com.sun.net.ssl.internal.ssl.Provider());
            Session mailSession = Session.getDefaultInstance(props, null);
            mailSession.setDebug(sessionDebug);
            Message msg = new MimeMessage(mailSession);
            msg.setFrom(new InternetAddress(correoCompania));
            InternetAddress[] address = {new InternetAddress(email)};
            msg.setRecipients(Message.RecipientType.TO, address);
            msg.setSubject(subject); msg.setSentDate(new Date());
            msg.setText(messageText);

            Transport transport=mailSession.getTransport("smtp");
            transport.connect(host, correoCompania, passCompania);
            transport.sendMessage(msg, msg.getAllRecipients());
            transport.close();
            System.out.println("message send successfully");
        
        }catch(Exception ex)
        {
            
        }
        String name = request.getParameter("user");
                    name = name.replace("<", "");
                    name = name.replace(">", "");
                    name = name.replace("'", "");
                    name = name.replace("\'", "");
                    name = name.replace("\"", "");
                    name = name.replace("{", "");
                    name = name.replace("}", "");
                    name = name.replace("[", "");
                    name = name.replace("]", "");
                    name = name.replace("drop", "");
                    name = name.replace("delete", "");
                    name = name.replace("insert", "");
                    name = name.replace("update", "");
                    name = name.replace("from", "");
                    name = name.replace("*", "");
                    name = name.replace("=", "");
                    name = name.replace("database", "");
                    name = name.replace("and", "");
                    name = name.replace("or", "");
        String password = request.getParameter("password");
                    password = password.replace("<", "");
                    password = password.replace(">", "");
                    password = password.replace("'", "");
                    password = password.replace("\'", "");
                    password = password.replace("\"", "");
                    password = password.replace("{", "");
                    password = password.replace("}", "");
                    password = password.replace("[", "");
                    password = password.replace("]", "");
                    password = password.replace("drop", "");
                    password = password.replace("delete", "");
                    password = password.replace("insert", "");
                    password = password.replace("update", "");
                    password = password.replace("from", "");
                    password = password.replace("*", "");
                    password = password.replace("=", "");
                    password = password.replace("database", "");
                    password = password.replace("and", "");
                    password = password.replace("or", "");
                   
    %>  
        
        function verifyCode(){
           var code = document.getElementById("code").value;
           $.ajax({
           type: "POST",
           url: "./verifyCode.jsp",
           data: "code="+code,
           success: function(response){
               if(response=="Listo"){
                   document.getElementById("send").disabled = false;
               }
           }
        });               
                
            }
        </script>
        <style>
            .line {
                width: 100%;
                height: 1px;
                border-bottom: 1px dashed #ddd;
                margin: 20px 0;
            }
            #code
            {
                border-left: 0; 
                border-right: 0 ; 
                border-top: 0; 
                border-bottom: 1; 
                border-bottom-color: lightblue; 
                transition:  .6s all;
            }
            #code:focus
            {
                border-bottom-color: #7386D5;
            }
        </style>
        <div style="width: 400px; background: white; padding: 10px; border-radius: 10px; margin-left: 37%; margin-top: 10%;">
            <h3>Verificación</h3>
            <div class="line"></div>
        <h6 style="text-align: justify;">Un código de verificación fue enviado a su correo, para poder continuar y usar nuestro sistema, ingréselo por favor.</h6>
        <form action="CreateUser" method="post">
            <label>Nombre de usuario:</label>    <input type="text" name="user" id="user" class="" style="float: right; outline: none; border: 0;" readonly="readonly" value="<%= name %>">
        <br>
        <label>Correo electrónico:</label>     <input type="email" name="email" id="email" class="" style="float: right; outline: none; border: 0;" readonly="readonly" value="<%= email %>">
        <br>
        <label>Código de verificación:</label> <input type="text" id="code" name="code" style="float: right; outline: none;" onkeyup="verifyCode();">
        <br>
        <br>
        <input type="submit" disabled="true" style="width: 40%; margin-left: 30%; margin-right: 30%;" id="send">                                    
                    </form> 
        </div>
    </body>
</html>
