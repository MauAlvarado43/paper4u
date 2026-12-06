package Model;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import Controller.Connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Mauricio
 */
public class modifyPassword extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");return;
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if(request.getSession().getAttribute("newp").toString().isEmpty()){
        response.sendRedirect("invalid.html");return;
        }
        else{
        
            if(request.getParameter("password").isEmpty()){
                response.sendRedirect("invalid.html");return;
            }
            else{
             String user = request.getSession().getAttribute("name").toString();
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
             String pass = request.getParameter("pp");
                    pass = pass.replace("<", "");
                    pass = pass.replace(">", "");
                    pass = pass.replace("'", "");
                    pass = pass.replace("\'", "");
                    pass = pass.replace("\"", "");
                    pass = pass.replace("{", "");
                    pass = pass.replace("}", "");
                    pass = pass.replace("[", "");
                    pass = pass.replace("]", "");
                    pass = pass.replace("drop", "");
                    pass = pass.replace("delete", "");
                    pass = pass.replace("insert", "");
                    pass = pass.replace("update", "");
                    pass = pass.replace("from", "");
                    pass = pass.replace("*", "");
                    pass = pass.replace("=", "");
                    pass = pass.replace("database", "");
                    pass = pass.replace("and", "");
                    pass = pass.replace("or", "");
            if(pass.equals("")){
            response.sendRedirect("invalid.html");return;
            }
            if(!pass.substring(0, 6).equals("$2y$12")){
                response.sendRedirect("invalid.html");return;
            }
            java.sql.Connection con = Connection.getConnection();
                try {
                    java.sql.PreparedStatement ps = con.prepareStatement("update musuario set Pas_use = ? where Nom_use = ?");
                    ps.setString(1, pass);
                    ps.setString(2, user);
                    ps.execute();
                    con.close();
                    response.sendRedirect("login.html");
                    return;
                    
                } catch (SQLException ex) {
                    response.sendRedirect("invalid.html");return;
                }
                
            }
            
        }
    }

    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
