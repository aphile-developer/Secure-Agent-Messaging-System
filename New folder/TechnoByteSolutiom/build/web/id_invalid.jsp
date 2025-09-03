<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>id_invalid Page</title>
    </head>
    <body>
        <h1>Id Invalid</h1>
        <%
           String msg = exception.getMessage();
        %>
        <p style="color:red">
            Error Message : <%=msg%>  
        </p>
        <p> 
            Please enter the options below:
        </p>
        <ol>
            <li><a href="index.html">Go to the menu page</a></li>
        </ol>
    </body>
</html>
