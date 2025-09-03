<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Decrypted Format Page</title>
    </head>
    <body>
        <h1>Decrypted Format</h1>
         <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> please press the button below to decrypt the message:
         </p>
         <form action="DecryptedFormatServlet.do" method="GET">
             <table>
                 <tr>
                     <td></td>
                     <td><input type="submit" value="Decrypted Message"/></td>
                 </tr>
             </table>
         </form>
    </body>
</html>
