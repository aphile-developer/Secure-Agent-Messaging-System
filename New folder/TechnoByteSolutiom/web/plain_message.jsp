<%-- 
    Document   : plain_message
    Created on : 07 Jul 2025, 2:05:26 PM
    Author     : aphil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>plain_message Page</title>
    </head>
    <body>
        <h1>Plain Message</h1>
        <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> again please enter the message:
         </p>
         <form action="EncryptMessageServlet.do" method="POST">
             <table>
                 <tr>
                     <td>Message:</td>
                     <td><input type="text" name="message" required=""/></td>
                 </tr>
                 <tr>
                     <td></td>
                     <td><input type="submit" value="Encrypt Message"/></td>
                 </tr>
             </table>
         </form>
    </body>
</html>
