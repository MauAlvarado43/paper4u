package Controller;

import java.sql.*;
import java.util.*;

public class Connection {
//Clase universal para obtener conexión a la base de datos
    public static java.sql.Connection getConnection (){

        String URL,username,password;
        URL = "jdbc:mysql://localhost/hscii?useUnicode=true&characterEncoding=utf8";
        username = System.getenv().getOrDefault("DB_USER", "root");
        password = System.getenv().getOrDefault("DB_PASSWORD", "");
    
        java.sql.Connection con = null;
    
    try{
        Class.forName("com.mysql.jdbc.Driver").newInstance();
        con = DriverManager.getConnection(URL,username,password);
    }catch(Exception e){
        System.out.println("Error en la conexión");
        System.out.println(e.getMessage());
        System.out.println(e.getStackTrace());
    }
    
        return con;
    
    }
}