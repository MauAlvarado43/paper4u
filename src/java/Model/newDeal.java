package Model;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import Controller.Connection;
import Controller.UserCommon.UserMethods;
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
public class newDeal extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");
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
        String name = request.getParameter("name");
        String user = request.getSession().getAttribute("id_user").toString();
        int can_neg = Integer.parseInt(request.getSession().getAttribute("qDeals").toString());
        java.sql.Connection con = Connection.getConnection();
        try {
            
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
            
            java.sql.PreparedStatement ps = con.prepareCall("insert into dnegocio (Nom_neg,Id_use,Id_inv) values (?,?,1)");
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery("select * from dnegocio where id_use = "+user);
            boolean exist = false;
            while(rs.next()){
                if(rs.getString("Nom_neg").equalsIgnoreCase(name)){
                    exist = false;
                }
            }
            
            String n = name;
            n = n.replace("<", "");
            n = n.replace(">", "");
            n = n.replace("'", "");
            n = n.replace("\'", "");
            n = n.replace("\"", "");
            n = n.replace("{", "");
            n = n.replace("}", "");
            n = n.replace("[", "");
            n = n.replace("]", "");
            n = n.replace("drop", "");
            n = n.replace("delete", "");
            n = n.replace("insert", "");
            n = n.replace("update", "");
            n = n.replace("from", "");
            n = n.replace("*", "");
            n = n.replace("=", "");
            n = n.replace("database", "");
            n = n.replace(" and ", "");
            n = n.replace(" or ", "");
            
            if(n.equals("")){
                System.out.println("webos");
            }
            else{
            ps.setString(1, n);
            ps.setString(2, user);
            ps.execute();
            UserMethods um = new UserMethods();
            um.updateMoreNeg(user,can_neg);
            }
            con.close();
        } catch (SQLException ex) {
            Logger.getLogger(newDeal.class.getName()).log(Level.SEVERE, null, ex);
        }

        response.sendRedirect("commonIndex.jsp");
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
