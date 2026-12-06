package Controller.UserCommon;

import Controller.Descripcion;
import Controller.Product;
import Controller.TipoProducto;
import Controller.UniMedida;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class InventoryMethods {
    
    public static int saveDescription(String txtDes,int idNeg){
        int est=0;
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "insert into mdescripcion(Txt_des,Id_neg) values(?,?)";
            PreparedStatement ps = null;
            boolean exist = false;
            String name = txtDes;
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
            
            if(name.equals("")){}
            else{
            ps = con.prepareStatement(q);
            ps.setString(1,name);
            ps.setInt(2, idNeg);
            est = ps.executeUpdate();
            }
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return est;
    }
    
    public static int saveUniMed(String nomUn, int idNeg){
        int est = 0;
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "insert into cunidad_medida(Nom_unm,Id_neg) values(?,?)";
            PreparedStatement ps = null;
            
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery("select * from cunidad_medida where id_neg = "+idNeg);
            String name = nomUn;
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
            
            boolean exist = false;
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
                    ps = con.prepareStatement(q);
                    ps.setString(1, name);
                    ps.setInt(2, idNeg);
                    est = ps.executeUpdate();
                }
            }
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return est;
    }
    
    public static int saveTipPro(String nomTpo, int idNeg){
        int est = 0;  
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "insert into ctipo_producto(Nom_tpo,Id_neg) values(?,?)";
            PreparedStatement ps = null;
            String name = nomTpo;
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
            
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery("select * from ctipo_producto where id_neg = "+idNeg);
            boolean exist = false;
            while(rs.next()){
                if(rs.getString("Nom_tpo").equalsIgnoreCase(name)){
                exist = true;
                }
            }
            if(exist == true){
            }
            else{
                if(name.equals("")){}
                else{
                    ps = con.prepareStatement(q);
                    ps.setString(1, name);
                    ps.setInt(2, idNeg);
                    est = ps.executeUpdate();
                }
            }
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        
        return est;
    }
    
    public static TipoProducto getTipoProByNombre(String nomTpo,int id_neg){
        TipoProducto TP = new TipoProducto();
        
        try{
        
             java.sql.Connection con = Controller.Connection.getConnection(); 
             String q = "Select * from ctipo_producto where Nom_tpo = ? and id_neg=?";
             PreparedStatement ps = null;
             
             ps = con.prepareStatement(q);
             ps.setString(1, nomTpo);
             ps.setInt(2, id_neg);
             ResultSet rs = ps.executeQuery();
             
             if (rs.next()) {
                TP.setId_tpo(rs.getInt(1));
                TP.setNom_tpo(rs.getString(2));
                TP.setId_neg(rs.getInt(3));
            }
            
             con.close();
             
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return TP;
    }
    
    public static UniMedida getUnidadByNomUni(String nomUnm,int id_neg){
        UniMedida UM = new UniMedida();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection(); 
            String q = "Select * from cunidad_medida where Nom_unm = ? and id_neg = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setString(1,nomUnm);
            ps.setInt(2, id_neg);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                UM.setId_unm(rs.getInt(1));
                UM.setNom_unm(rs.getString(2));
                UM.setId_neg(rs.getInt(3));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return UM;
    }
    
    public static Descripcion getDescripcionByNomDes(String nomDes){
        Descripcion DE = new Descripcion();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection(); 
            String q = "Select * from mdescripcion where Txt_des = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setString(1, nomDes);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                DE.setId_des(rs.getInt(1));
                DE.setTxt_des(rs.getString(2));
                DE.setId_neg(rs.getInt(3));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return DE;
    }
    
    public static TipoProducto getTipProById(int Id_tpo){
        TipoProducto TP = new TipoProducto();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection(); 
            String q = "Select * from ctipo_producto where id_tpo = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_tpo);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                TP.setId_tpo(rs.getInt(1));
                TP.setNom_tpo(rs.getString(2));
                TP.setId_neg(rs.getInt(3));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return TP;
    }

    public static UniMedida getMedidaById(int Id_unm){
        UniMedida UM = new UniMedida();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection(); 
            String q = "Select * from cunidad_medida where id_unm = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_unm);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                UM.setId_unm(rs.getInt(1));
                UM.setNom_unm(rs.getString(2));
                UM.setId_neg(rs.getInt(3));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return UM;
    }
    
    public static Descripcion getDescripcionById(int Id_des){
        Descripcion DE = new Descripcion();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection(); 
            String q = "Select * from mdescripcion where Id_des = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_des);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                DE.setId_des(rs.getInt(1));
                DE.setTxt_des(rs.getString(2));
                DE.setId_neg(rs.getInt(3));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return DE;
    }    
    
    public static List<TipoProducto> getAllTipPro(int Id_neg){
        List<TipoProducto> Lista = new ArrayList<TipoProducto>();
        
        try{
        
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "Select * from ctipo_producto where Id_neg = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_neg);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                TipoProducto TP = new TipoProducto();
                TP.setId_tpo(rs.getInt(1));
                TP.setNom_tpo(rs.getString(2));
                TP.setId_neg(rs.getInt(3));
                Lista.add(TP);
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");            
        }
        return Lista;
    }
    
    public static List<UniMedida> getAllUnidad(int Id_neg){
        List<UniMedida> Lista = new ArrayList<UniMedida>();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "select * from cunidad_medida where Id_neg = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_neg);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                UniMedida UM = new UniMedida();
                UM.setId_unm(rs.getInt(1));
                UM.setNom_unm(rs.getString(2));
                UM.setId_neg(rs.getInt(3));
                Lista.add(UM);
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");        
        }
        return Lista;
    }
    
    public static List<Descripcion> getAllDescripciones(int Id_neg){
        List<Descripcion> Lista = new ArrayList<Descripcion>();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "Select * from mdescripcion where Id_neg = ?";
            PreparedStatement ps = null;
                   
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_neg);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                Descripcion DE = new Descripcion();
                DE.setId_des(rs.getInt(1));
                DE.setTxt_des(rs.getString(2));
                DE.setId_neg(rs.getInt(3));
                Lista.add(DE);
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");     
        }
        
        return Lista;
    }
    
    public static List<Product> getAllProducts(int Id_neg){
        List<Product> Lista = new ArrayList<Product>();
    
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "Select * from mproducto where Id_neg = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_neg);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                Product PR = new Product();
                PR.setId_pro(rs.getInt(1));
                PR.setNom_pro(rs.getString(2));
                PR.setPre_ven(rs.getFloat(3));
                PR.setFec_ivt(rs.getString(4));
                PR.setPre_com(rs.getFloat(5));
                PR.setCan_ivt(rs.getInt(6));
                PR.setId_neg(rs.getInt(7));
                PR.setId_unm(rs.getInt(8));
                PR.setId_des(rs.getInt(9));
                PR.setId_tpo(rs.getInt(10));
                Lista.add(PR);
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");   
        }
        return Lista;
    }
    
    public static int saveProduct(String Nom_pro,float Pre_ven,String Fec_ivt,float Pre_com,int Can_ivt,int Id_neg, int Id_unm, int Id_des, int Id_tpo){
        int est = 0;
        try{
         
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "insert into mproducto(Nom_pro,Pre_ven,Fec_ivt,Pre_com,Can_ivt,Id_neg,Id_unm,Id_des,Id_tpo) values(?,?,?,?,?,?,?,?,?)";
            PreparedStatement ps = null;
            
            String name = Nom_pro;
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
            
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery("select * from mproducto where id_neg = "+Id_neg);
            boolean exist = false;
            while(rs.next()){
                if(rs.getString("Nom_pro").equalsIgnoreCase(name)){
                exist = true;
                }
            }
            if(exist == true){
            }
            else{
                if(name.equals("")){
                    System.out.println("webos");
                }
                else{
                    ps = con.prepareStatement(q);
                    ps.setString(1,name);
                    ps.setFloat(2,Pre_ven);
                    ps.setString(3,Fec_ivt);
                    ps.setFloat(4,Pre_com);
                    ps.setInt(5,Can_ivt);
                    ps.setInt(6,Id_neg);
                    ps.setInt(7,Id_unm);
                    ps.setInt(8, Id_des);
                    ps.setInt(9, Id_tpo);

                    est = ps.executeUpdate();
                }
            } 
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return est;
    }
    
    public static Product getProductById(int Id_pro){
        Product P = new Product();
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "Select * from mproducto where Id_pro = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_pro);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                P.setId_pro(rs.getInt(1));
                P.setNom_pro(rs.getString(2));
                P.setPre_ven(rs.getFloat(3));
                P.setFec_ivt(rs.getString(4));
                P.setPre_com(rs.getFloat(5));
                P.setCan_ivt(rs.getInt(6));
                P.setId_neg(rs.getInt(7));
                P.setId_unm(rs.getInt(8));
                P.setId_des(rs.getInt(9));
                P.setId_tpo(rs.getInt(10));
            }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return P;
    }
 
    public static int deleteProduct(int Id_pro){
        int est = 0;
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "delete from mproducto where Id_pro = ?";
            PreparedStatement ps = null;
            
            ps = con.prepareStatement(q);
            ps.setInt(1, Id_pro);
            est = ps.executeUpdate();
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        return est;
    }
 
    public static int actualizarProduct(String Nom_pro,float Pre_ven,String Fec_ivt,float Pre_com,int Can_ivt,int Id_neg, int Id_unm, int Id_des, int Id_tpo, int Id_pro){
        int est = 0;
        
        try{
            
            java.sql.Connection con = Controller.Connection.getConnection();
            String q = "update mproducto set Nom_pro = ?,Pre_ven = ?,Fec_ivt = ?, Pre_com = ?, Can_ivt = ?, Id_neg = ?, Id_unm = ?,Id_des = ?, Id_tpo = ? where Id_pro = ?" ;
            PreparedStatement ps = null;
            
            String name = Nom_pro;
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
            
            java.sql.Statement set = con.createStatement();
            java.sql.ResultSet rs = set.executeQuery(" select * from mproducto where id_neg = "+Id_neg);
            boolean x = false;
            while(rs.next()){
                if(name.equalsIgnoreCase(rs.getString("nom_pro")) && Id_pro!=rs.getInt("id_pro")){
                    x=true;
                }
            }
            if(name.equals("")){
                    System.out.println("webos");
                }
            else if(x==true){}
                else{
                    ps = con.prepareStatement(q);
                    ps.setString(1,name);
                    ps.setFloat(2,Pre_ven);
                    ps.setString(3,da);
                    ps.setFloat(4,Pre_com);
                    ps.setInt(5,Can_ivt);
                    ps.setInt(6,Id_neg);
                    ps.setInt(7,Id_unm);
                    ps.setInt(8,Id_des);
                    ps.setInt(9,Id_tpo);
                    ps.setInt(10,Id_pro);
                    est = ps.executeUpdate();
                }
            
            con.close();
            
        }catch(Exception g){
            System.out.println(g.getStackTrace());
            System.out.println(g.getMessage());
            System.out.println("No Funcionó la conexión");
        }
        
        return est;
    }
}