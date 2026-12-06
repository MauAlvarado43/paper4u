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
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Mauricio
 */
public class deleteDeal extends HttpServlet {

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
        int id_neg=0;
        String name_neg = request.getParameter("name");
        String user = request.getSession().getAttribute("id_user").toString();
        java.sql.Connection con1 = Connection.getConnection();
        java.sql.Statement set1;
        try {
            set1 = con1.createStatement();
            java.sql.ResultSet rs1 = set1.executeQuery("select * from dnegocio where Nom_neg='"+name_neg+"' and Id_use = "+user);
        while (rs1.next()){
        id_neg = rs1.getInt("Id_neg");
        }
        } catch (SQLException ex) {
            Logger.getLogger(deleteDeal.class.getName()).log(Level.SEVERE, null, ex);
        }
        try 
        {  
            set1 = con1.createStatement();
            java.sql.ResultSet rs = set1.executeQuery("select * from mproducto where id_neg="+id_neg);
            while(rs.next()){
            set1 = con1.createStatement();
            set1.execute("delete from eventa where id_pro = "+rs.getInt("id_pro"));
            }
            set1 = con1.createStatement();
            set1.execute("delete from mproducto where id_neg = "+id_neg);
            set1 = con1.createStatement();
            set1.execute("delete from mdescripcion where id_neg = "+id_neg);
            set1 = con1.createStatement();
            set1.execute("delete from cunidad_medida where id_neg = "+id_neg);
            set1 = con1.createStatement();
            set1.execute("delete from ctipo_producto where id_neg = "+id_neg);
            set1 = con1.createStatement();
            set1.execute("delete from dnegocio where id_neg = "+id_neg);
            UserMethods um = new UserMethods();
            um.deleteMoreNeg(user,id_neg);
            con1.close();
        } catch (SQLException ex) {
            Logger.getLogger(deleteDeal.class.getName()).log(Level.SEVERE, null, ex);
        }
        Cookie[] c = request.getCookies();
        for(int i = 0;i<c.length;i++){
            c[i].setMaxAge(60*60*8);
            response.addCookie(c[i]);
        }
        response.sendRedirect("commonIndex.jsp");
        
    }


    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
