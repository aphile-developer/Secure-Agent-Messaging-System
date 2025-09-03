<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Decrypted Format Outcome Page</title>
    </head>
    <body>
        <h1>Decrypted Format Outcome</h1>
         <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
            List<String>decrypted = (List<String>)request.getAttribute("decrypted");
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> This is your outcome below:
         </p>
         <table>
             <th>Message:</th>
             <%
                 String msg = "";
                 for (int i = 0; i < decrypted.size(); i++)
                 {
                   if(i==0)
                   {
                       msg += decrypted.get(i);
                   }
                   else{
                       msg += " , "+ decrypted.get(i);
                   }
                 }
             %>
             <td><%=msg%></td>
         </table>
        <p>
            Please choose the options below:
        </p>
        <ol>
            <li><a href="logout.jsp">Log Out.</a></li>
            <li><a href="menu.jsp">Go to the menu page.</a></li>
        </ol>
    </body>
</html>
