/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Model;

import Controller.Descripcion;
import Controller.Product;
import Controller.TipoProducto;
import Controller.UniMedida;
import Controller.UserCommon.InventoryMethods;
import Controller.Validate;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Cristóforo
 */
public class CreateProduct extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");return;
    }
    
    @Override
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
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            request.getSession().setAttribute("module", "CP");
            if(request.getParameter("Nom_pro").isEmpty()){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            if(request.getParameter("Pre_com").isEmpty()){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            if(request.getParameter("Pre_ven").isEmpty()){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            if(request.getParameter("Can_ivt").isEmpty()){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            
            String Nom_pro = request.getParameter("Nom_pro");
                       
            Date date = new java.util.Date();
            String year = Integer.toString(date.getYear()+1900);
            String day = Integer.toString(date.getDate());
            String month = Integer.toString(date.getMonth()+1);
            String hour = Integer.toString(date.getHours());
            String minute = Integer.toString(date.getMinutes());
            String second = Integer.toString(date.getSeconds());
            if((date.getMonth()+1)<10){month="0"+month;}
            if((date.getDay())<10){day="0"+day;}
            String Fec_ivt = year+"-"+month+"-"+day+" "+hour+":"+minute+":"+second;
            String Pre_comm = request.getParameter("Pre_com");
            String Pre_venn = request.getParameter("Pre_ven");
            String cant = request.getParameter("Can_ivt");

            Validate v = new Validate();
            
            int contains = 0;
            for(int i = 0;i<Pre_comm.length();i++){
                char c = Pre_comm.charAt(i);
                String ch = Character.toString(c);
                if(ch.equals(".")){
                contains++;
                }
            }

            if(contains>1){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            contains = 0;
            for(int i = 0;i<Pre_venn.length();i++){
                char c = Pre_venn.charAt(i);
                String ch = Character.toString(c);
                if(ch.equals(".")){
                contains++;
                }
            }
            if(contains>1){
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");return;
            }
            contains = 0;
            for(int i = 0;i<cant.length();i++){
                char c = cant.charAt(i);
                String ch = Character.toString(c);
                if(ch.equals(".")){
                contains++;
                }
            }
            if(contains>0){
            response.sendRedirect("invalid.html");return;
            }
            
            if(v.number(request.getSession().getAttribute("id_neg").toString())==false){
                System.out.println("ño");
                response.sendRedirect("invalid.html");return;
            }
            if(v.decimal(request.getParameter("Pre_ven"))==false){
                System.out.println("ñoño");
                response.sendRedirect("invalid.html");return;
            }
            if(v.decimal(request.getParameter("Pre_com"))==false){
                System.out.println("ñoñoño");
                response.sendRedirect("invalid.html");return;
            }
            
            float Pre_ven = Float.parseFloat(request.getParameter("Pre_ven"));
            float Pre_com = Float.parseFloat(request.getParameter("Pre_com"));
            int Can_ivt = Integer.parseInt(request.getParameter("Can_ivt"));
            int Id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
            String Nom_unm = request.getParameter("Id_unm");
            String Nom_des = request.getParameter("Id_des");
            String Nom_tpo = request.getParameter("Id_tpo");
            String na = new String(Nom_pro.getBytes(),"UTF-8");
            String tp = new String(Nom_tpo.getBytes(),"UTF-8");
            String un = new String(Nom_unm.getBytes(),"UTF-8");
            String des = new String(Nom_des.getBytes(),"UTF-8");
            if(v.text(na)==false){
                response.sendRedirect("invalid.html");return;
            }
            if(v.text(tp)==false){
                response.sendRedirect("invalid.html");return;
            }
            if(v.text(Nom_unm)==false){
                System.out.println("3");
                response.sendRedirect("invalid.html");return;
            }
            if(v.text(Nom_unm)==false){
                System.out.println("3");
                response.sendRedirect("invalid.html");return;
            }
            
            TipoProducto TP = InventoryMethods.getTipoProByNombre(Nom_tpo,Id_neg);
            int id_tpo = TP.getId_tpo();
            UniMedida UM = InventoryMethods.getUnidadByNomUni(Nom_unm,Id_neg);
            int id_unm = UM.getId_unm();
            
            int save = InventoryMethods.saveDescription(Nom_des, Id_neg);
            Descripcion DE = InventoryMethods.getDescripcionByNomDes(Nom_des);
            
            int id_des = DE.getId_des();
            
            int p = InventoryMethods.saveProduct(Nom_pro, Pre_ven, Fec_ivt, Pre_com, Can_ivt, Id_neg, id_unm, id_des, id_tpo);
            Cookie[] c = request.getCookies();
            for(int i = 0;i<c.length;i++){
                c[i].setMaxAge(60*60*8);
                response.addCookie(c[i]);
            }
            request.getSession().setAttribute("id_neg", Id_neg);
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");
            }

        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
