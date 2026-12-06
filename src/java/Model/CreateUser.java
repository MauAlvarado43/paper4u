package Model;

import Controller.User;
import Controller.UserCommon.UserMethods;
import Controller.Validate;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CreateUser extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");return;
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
//Inicializar variables
        
        PrintWriter out = response.getWriter();
        
        if(request.getSession().getAttribute("activation").toString().isEmpty()){
        response.sendRedirect("invalid.html");
            System.out.println("No code");
        return;
        }
        
        if(request.getSession().getAttribute("activation").toString().equals("false")){
            response.sendRedirect("invalid.html");
            System.out.println("No coincide");
            return;
        }
        
        if(request.getParameter("email").isEmpty()){
        response.sendRedirect("invalid.html");
            System.out.println("No email");
        return;
        }
        if(request.getSession().getAttribute("password").toString().isEmpty()){
        response.sendRedirect("invalid.html");
            System.out.println("No pass");
        return;
        }
        if(request.getParameter("user").isEmpty()){;
        response.sendRedirect("invalid.html");
            System.out.println("No user");
        return;
        }
        
        String email = request.getParameter("email");
        String password = request.getSession().getAttribute("password").toString();
        String user = request.getParameter("user");
        if(!password.substring(0, 6).equals("$2y$12")){
           response.sendRedirect("index.html");return;
        }
        
//Establecer los datos para el objeto usuario
            
        User us = new User();
        us.setEmail(email);
        us.setLevel(1);
        us.setPassword(password);
        us.setUser(user);

//Crear cookies
        
        Cookie username = new Cookie("user",user);
        Cookie pass = new Cookie("password",password);
        
        username.setMaxAge(60*60*24);
        pass.setMaxAge(60*60*24);
        
//Ejecutar el método de usuario 'Guardar Usuario' pasándole el objeto que creamos
        
        UserMethods um = new UserMethods();
        um.saveUser(us);
        
        response.sendRedirect("login.html");

    }


    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
