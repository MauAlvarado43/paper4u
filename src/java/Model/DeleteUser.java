/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Model;

import Controller.Connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.sql.Statement;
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
public class DeleteUser extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");return;
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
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
        String user = request.getParameter("username");
        
            String name = user;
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
            name = name.replace(" and ", "");
            name = name.replace(" or ", "");
            
        java.sql.Connection con = Connection.getConnection();
        try {
            Statement set = con.createStatement();
            set.executeUpdate("delete from musuario where nom_use = '"+user+"'");
        } catch (SQLException ex) {
            Logger.getLogger(DeleteUser.class.getName()).log(Level.SEVERE, null, ex);
        }
        response.sendRedirect("users.jps");
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
