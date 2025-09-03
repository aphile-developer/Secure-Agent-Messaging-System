<%@page import="java.util.Date"%>
<%@page import="za.ac.tut.web.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>details_outcome Page</title>
    </head>
    <body>
        <h1>Details Outcome</h1>
         <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
            Message msg = (Message)request.getAttribute("message");
            Integer length = msg.getLength();
            String message = msg.getMessage();
            Date createdDate = msg.getCreationDate();
            Long id = msg.getIdNo();
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> This is your outcome below:
         </p>
         <table>
             <tr>
                 <td>Message:</td>
                 <td><%=message%></td>
             </tr>
              <tr>
                 <td>Creation Date:</td>
                 <td><%=createdDate%></td>
             </tr>
              <tr>
                 <td>Length:</td>
                 <td><%=length%></td>
             </tr>
              <tr>
                 <td>id Number:</td>
                 <td><%=id%></td>
             </tr>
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
