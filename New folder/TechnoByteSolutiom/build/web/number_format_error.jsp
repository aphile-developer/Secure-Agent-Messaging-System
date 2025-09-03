<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>number_format_error Page</title>
    </head>
    <body>
        <h1>number_format_error</h1>
        <%
           String message = exception.getMessage();
        %>
        <p>
            Error Message : <%=message%>
        </p>
        <p>
            Please enter the options below:
        </p>
        <ol>
            <li><a href="index.html">Go to the menu page</a></li>
        </ol>
    </body>
</html>
