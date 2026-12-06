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

public class CreateUnity extends HttpServlet {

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

            Validate v = new Validate();
            
            if(v.text(request.getParameter("Nom_unm"))==false){
            response.sendRedirect("invalid.html");return;
            }
            if(v.number(request.getSession().getAttribute("id_neg").toString())==false){
            response.sendRedirect("invalid.html");return;
            }
            
            String Nom_unm = request.getParameter("Nom_unm");
            int Id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
            request.getSession().setAttribute("id_neg", Id_neg);
            request.getSession().setAttribute("module", "CU");
            

            
            Cookie[] c = request.getCookies();
            for(int i = 0;i<c.length;i++){
                c[i].setMaxAge(60*60*8);
                response.addCookie(c[i]);
            }
            int e = InventoryMethods.saveUniMed(Nom_unm, Id_neg);
            response.sendRedirect("userInventory.jsp");
            
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
