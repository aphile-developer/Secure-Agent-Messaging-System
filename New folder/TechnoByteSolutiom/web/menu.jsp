<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu Page</title>
    </head>
    <body>
        <h1>Menu</h1>
         <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> again please click one of the following options below:
         </p>
         <ol>
             <li><a href="plain_message.jsp">Enter a plain message</a></li>
             <li><a href="decrypted_format.jsp">View All the messages in a decrypted format.</a></li>
             <li><a href="details.jsp">View All the details of the longest message received.</a></li>
         </ol>
    </body>
</html>
