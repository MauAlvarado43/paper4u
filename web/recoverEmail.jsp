<%@page import="Controller.Connection"%>
<%@page import="javax.mail.Transport"%>
<%@page import="java.util.Date"%>
<%@page import="javax.mail.internet.MimeMessage"%>
<%@page import="javax.mail.internet.InternetAddress"%>
<%@page import="javax.mail.Message"%>
<%@page import="javax.mail.Session"%>
<%@page import="Controller.Email"%>
<%@page import="java.util.Properties"%>
<%@page import="Controller.User"%>
<%
    try{
if(request.getParameter("user").isEmpty()){
response.sendRedirect("register.html");return;
}
            
            java.sql.Connection con = Connection.getConnection();
            java.sql.Statement set  = con.createStatement();
            
            String user = request.getParameter("user");
                    user = user.replace("<", "");
                    user = user.replace(">", "");
                    user = user.replace("'", "");
                    user = user.replace("\'", "");
                    user = user.replace("\"", "");
                    user = user.replace("{", "");
                    user = user.replace("}", "");
                    user = user.replace("[", "");
                    user = user.replace("]", "");
                    user = user.replace("drop", "");
                    user = user.replace("delete", "");
                    user = user.replace("insert", "");
                    user = user.replace("update", "");
                    user = user.replace("from", "");
                    user = user.replace("*", "");
                    user = user.replace("=", "");
                    user = user.replace("database", "");
                    user = user.replace("and", "");
                    user = user.replace("or", "");
            request.getSession().setAttribute("name", user);
            java.sql.ResultSet rs = set.executeQuery("select * from musuario");
            String email = "";
            while(rs.next()){
                if(rs.getString("Nom_use").equals(user)){
                    email = rs.getString("Cor_use");
                }
            }
            con.close();
    if(email.equals("")){
    response.sendRedirect("register.html");return;
    }
    else{
try{ 
            String correoAdmin1 = "oxxoalvarado@gmail.com";
            Email codex = new Email();
            String code = codex.randomString();
            request.getSession().setAttribute("nom_use", user);
            request.getSession().setAttribute("code", code);
            request.getSession().setAttribute("activation", "false");
            
//Cosas del envío de correo
            String host ="smtp.gmail.com" ; 
            String correoCompania = "hypersoftcode@gmail.com";
            String passCompania = System.getenv("MAIL_PASS");
//Asunto y mensaje del correo enviado :p
            String subject = "Recuperación de cuenta en PaperToYou";
            String messageText = "He aquí el código de verificación para recuperar su cuenta, por favor ingreselo en nuestra página: \n"+code;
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
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Recuperar Contraseña</title>
        <meta charset="UTF-8">
        <link rel="shortcut icon" href="./img/logo (2).png">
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
        <script>
            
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
    </head>
    <body style="background: #7386D5;">
        <div style="width: 400px; background: white; padding: 10px; border-radius: 10px; margin-left: 37%; margin-top: 15%;">
            <center>
                Ha sido enviado un código de autentificación a su cuenta de correo electrónico registrada, por favor ingrésela:<br>
        <form method="post" action='newPassword.jsp'>
            <label>Código de verificación:</label> <input type="text" id="code" name="code" onkeyup="verifyCode();"><br><br>
        <input type="submit" disabled="true" id="send">
        </form>
            </center>
        </div>
    </body>
</html>
<%}catch(Exception e){response.sendRedirect("invalid.html");return;}%>
