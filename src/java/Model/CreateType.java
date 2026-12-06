/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Model;

import Controller.UserCommon.InventoryMethods;
import Controller.Validate;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Cristóforo
 */
public class CreateType extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            request.getSession().invalidate();
            response.sendRedirect("index.html");return;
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
            
            String Nom_tpo = request.getParameter("Nom_tpo");
            String na = new String(Nom_tpo.getBytes(),"UTF-8");
            Validate v = new Validate();
            if(v.text(na)==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.number(request.getSession().getAttribute("id_neg").toString())==false){
                System.out.println("ñoño");
            response.sendRedirect("invalid.html");return;
            }
            
            int Id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
            int e = InventoryMethods.saveTipPro(Nom_tpo, Id_neg);
            
            
            
            Cookie[] c = request.getCookies();
            for(int i = 0;i<c.length;i++){
                c[i].setMaxAge(60*60*8);
                response.addCookie(c[i]);
            }
            
            request.getSession().setAttribute("id_neg", Id_neg);
            request.getSession().setAttribute("module", "CT");
            response.sendRedirect("userInventory.jsp");

        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
