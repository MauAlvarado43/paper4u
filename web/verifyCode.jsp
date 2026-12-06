<%
String code = request.getParameter("code");
String realCode = request.getSession().getAttribute("code").toString();
System.out.println(realCode);
if(code.equals(realCode)){
request.getSession().setAttribute("activation", "true");
out.print("Listo");
}
else{
out.print("Ño");
}
%>