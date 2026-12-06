package Model;

import Controller.Descripcion;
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

public class UpdateProduct extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("invalid.html");return;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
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
        try (PrintWriter out = response.getWriter()) {
            
            Validate v = new Validate();
            String no = new String(request.getParameter("nameProduct").getBytes(),"UTF-8");
            String tpo = new String(request.getParameter("tPO").getBytes(),"UTF-8");
            String unm = new String(request.getParameter("uM").getBytes(),"UTF-8");
            String dsp = new String(request.getParameter("description").getBytes(),"UTF-8");
            String old = request.getParameter("oldNameProduct");
            
            if(v.text(no)==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.decimal(request.getParameter("priceVen"))==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.decimal(request.getParameter("priceCom"))==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.number(request.getParameter("quantity"))==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.number(request.getSession().getAttribute("id_neg").toString())==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.text(unm)==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.both(dsp)==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.text(tpo)==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.number(old)==false){
            response.sendRedirect("invalid.html");return;
            }
            
            
            String Nom_pro = request.getParameter("nameProduct");
            
            float Pre_ven = Float.parseFloat(request.getParameter("priceVen"));
            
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
            
            float Pre_com = Float.parseFloat(request.getParameter("priceCom"));
            int Can_ivt = Integer.parseInt(request.getParameter("quantity"));
            int Id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
            String Nom_unm = request.getParameter("uM");
            String Nom_des = request.getParameter("description");
            String Nom_tpo = request.getParameter("tPO");
            int Id_pro = Integer.parseInt(request.getParameter("oldNameProduct"));
            
            
            TipoProducto TP = InventoryMethods.getTipoProByNombre(Nom_tpo,Id_neg);
            int id_tpo = TP.getId_tpo();
            UniMedida UM = InventoryMethods.getUnidadByNomUni(Nom_unm,Id_neg);
            int id_unm = UM.getId_unm();
            
            int save = InventoryMethods.saveDescription(Nom_des, Id_neg);
            Descripcion DE = InventoryMethods.getDescripcionByNomDes(Nom_des);
            
            int id_des = DE.getId_des();
            
            int est = InventoryMethods.actualizarProduct(Nom_pro, Pre_ven, Fec_ivt, Pre_com, Can_ivt, Id_neg, id_unm, id_des, id_tpo, Id_pro);
            request.getSession().setAttribute("id_neg", Id_neg);
            Cookie[] c = request.getCookies();
            for(int i = 0;i<c.length;i++){
                c[i].setMaxAge(60*60*8);
                response.addCookie(c[i]);
            }
            request.getSession().setAttribute("module", "CP");
            response.sendRedirect("userInventory.jsp");

            
           
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
