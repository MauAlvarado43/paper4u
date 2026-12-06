/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Model;

import Controller.Connection;
import Controller.Validate;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Mauricio
 */
public class updateUnity extends HttpServlet {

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
if(level != 2){request.getSession().invalidate();response.sendRedirect("login.html");return;}
        int id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
        int id = Integer.parseInt(request.getParameter("Id_UM"));
        String name = request.getParameter("Nom_UM");
        java.sql.Connection con = Connection.getConnection();
        
        Validate v = new Validate();
            
        if(v.text(name)==false){
        try {
            con.close();
        } catch (SQLException ex) {
            
        }
            response.sendRedirect("invalid.html");return;
        }
        if(v.number(request.getSession().getAttribute("id_neg").toString())==false){
                    try {
            con.close();
        } catch (SQLException ex) {
            
        }
            response.sendRedirect("invalid.html");return;
        }
        if(v.number(Integer.toString(id))==false){
                    try {
            con.close();
        } catch (SQLException ex) {
            
        }
            response.sendRedirect("invalid.html");return;
        }
        
        try {
            java.sql.PreparedStatement ps = con.prepareStatement("update cunidad_medida set Nom_unm=? where Id_unm=?");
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
                    boolean exist = false;
                    java.sql.Statement set = con.createStatement();
                    java.sql.ResultSet rs = set.executeQuery("select * from cunidad_medida where id_neg = "+id_neg);
                    while(rs.next()){
                        if(rs.getString("Nom_unm").equalsIgnoreCase(name)){
                            exist = true;
                        }
                    }
                    if(exist == true){
                    }
                    else{
                        if(name.equals("")){}
                        else{
                            ps.setString(1, name);
                            ps.setInt(2, id);
                            ps.execute();
                        }
                    }
                    con.close();
        } catch (SQLException ex) {
        }
        Cookie[] c = request.getCookies();
        for(int i = 0;i<c.length;i++){
            c[i].setMaxAge(60*60*8);
            response.addCookie(c[i]);
        }
        request.getSession().setAttribute("module", "CU");
        response.sendRedirect("userInventory.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
