package Controller.UserCommon;

import Controller.Connection;
import Controller.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;

public class UserMethods {

    public static int saveUser(User us){
//Inicializar las variables;
        
        int est = 0;
        
        java.sql.Connection con = Connection.getConnection();        
        String q = "insert into musuario (Nom_use,Pas_use,Tel_use,Cor_use,Id_tus,Id_est,Can_neg,Con_use) values (?,?,?,?,?,?,?,?)";
        PreparedStatement ps = null;
        
        try {
            
//Ingresar los datos a la sentencia preparada  
            Date date = new java.util.Date();
            String year = Integer.toString(date.getYear()+1900);
            String day = Integer.toString(date.getDate());
            String month = Integer.toString(date.getMonth()+1);
            String hour = Integer.toString(date.getHours());
            String minute = Integer.toString(date.getMinutes());
            String second = Integer.toString(date.getSeconds());
            if((date.getMonth()+1)<10){month="0"+month;}
            if((date.getDay())<10){day="0"+day;}
            String rightNow = year+"-"+month+"-"+day+" "+hour+":"+minute+":"+second;
            
            String name = us.getUser();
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
            
            String email = us.getEmail();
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
            
            String pass = us.getPassword();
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
 
            boolean emailx = false;
            boolean userx = false;
            
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery("select * from musuario");
            
            while(rs.next()){
            
                if(rs.getString("Cor_use").equals(email)){
                emailx = true;
                }
                if(rs.getString("Nom_use").equals(name)){
                userx = true;
                }
            
            }
            
            if(emailx == false && userx == false){
                ps = con.prepareStatement(q);
                ps.setString(1, name);
                ps.setString(2, pass);
                ps.setInt(3,0);
                ps.setString(4, email);
                ps.setInt(5, 2);
                ps.setInt(6, 1);
                ps.setInt(7, 0);
                ps.setString(8, rightNow);
//Ejecutar la sentencia 
                est = ps.executeUpdate();
                con.close();
            }
            
        } catch (Exception e) {
            System.out.println("No se conectó a la tabla");
            System.out.println(e.getMessage());
            System.out.println(e.getStackTrace());
        }
        
            return est;
    }
    
    public static void deleteUser(String user){
        java.sql.Connection con = Connection.getConnection();        
        String q = "delete from musuario where nom_use = '"+user+"'";
        try {
            Statement set = con.createStatement();
            set.executeUpdate(q);
        } catch (SQLException ex) {
            Logger.getLogger(UserMethods.class.getName()).log(Level.SEVERE, null, ex);
        }

    }
    public static void updateMoreNeg(String user,int cont){
    java.sql.Connection con = Connection.getConnection();  
    String p = "select * from musuario";
        try {
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery(p);
            while(rs.next()){
                if(rs.getInt("id_use")==Integer.parseInt(user)){
                    cont = rs.getInt("Can_neg");
                }
            }
            cont ++;
            if(cont>3){
            return;
            }
            java.sql.PreparedStatement ps = con.prepareStatement("update musuario set Can_neg = ? where id_use = ?");
            
            set.execute("update musuario set Can_neg = "+cont+" where id_use = "+user);
        } catch (SQLException ex) {
            Logger.getLogger(UserMethods.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    public static void deleteMoreNeg(String user,int cont){
    java.sql.Connection con = Connection.getConnection();  
    String p = "select * from musuario";
        try {
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery(p);
            while(rs.next()){
                if(rs.getInt("id_use")==Integer.parseInt(user)){
                    cont = rs.getInt("Can_neg");
                }
            }
            cont --;
            if(cont<0){}
            else{
            set = con.createStatement();
            set.execute("update musuario set Can_neg = "+cont+" where id_use = "+user);
            }
            con.close();
        } catch (SQLException ex) {
            Logger.getLogger(UserMethods.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
}
