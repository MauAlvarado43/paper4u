package Model;

import Controller.Connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LevelUser extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");return;
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
            request.getSession().invalidate();
//Redireccionar dependiendo del tipo de usuario que sea   
            if(request.getParameter("user").isEmpty()){
                response.sendRedirect("index.html");return;
            }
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
        
        java.sql.Connection con = Connection.getConnection();       
        String q = "select * from musuario";
        int level = 0;
        int id_user = 0;
        int cant = 0;
        int bit = 0;
        try {
            Statement set = con.createStatement();
            ResultSet rs = set.executeQuery(q);
            while(rs.next()){
                try{
                    if(rs.getString("Nom_use").equals(user)){
                    bit++;
                    level = rs.getInt("Id_tus");
                    id_user = rs.getInt("Id_use");
                    cant = rs.getInt("Can_neg");
                    }

                }catch(Exception e){
                id_user = 0;
                }
            }
            if(bit != 1){
            response.sendRedirect("index.html");return; 
            }
            HttpSession session = request.getSession();
            session.setAttribute("level", level);
            session.setAttribute("id_user", id_user);
            
            Date date = new java.util.Date();
            String year = Integer.toString(date.getYear()+1900);
            String day = Integer.toString(date.getDate());
            String month = Integer.toString(date.getMonth()+1);
            String hour = Integer.toString(date.getHours());
            String minute = Integer.toString(date.getMinutes());
            String second = Integer.toString(date.getSeconds());
            if((date.getMonth()+1)<10){month="0"+month;}
            if((date.getDay())<10){day="0"+day;}
            String da = year+"-"+month+"-"+day+" "+hour+":"+minute+":"+second;
            
            set = con.createStatement();
            set.executeUpdate("update musuario set Con_use = '"+da+"' where Id_use = "+id_user);
            
            if(level == 1){response.sendRedirect("adminIndex.jsp");return;}
            else if (level == 2){
            session.setAttribute("qDeals", cant);
            session.setMaxInactiveInterval(60*60*8);
            response.sendRedirect("commonIndex.jsp");return;}
            else{
                response.sendRedirect("index.html");return;
            }
            
        } catch (SQLException ex) {
            Logger.getLogger(LevelUser.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
