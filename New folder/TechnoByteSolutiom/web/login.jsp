<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
    </head>
    <body>
        <h1>Login</h1>
         <%
            String comp_name = application.getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
         %>
         <p>
             Hey <b><%=name%></b> , this is <b><%=comp_name%></b> Enter your credintials below:
         </p>
         
         <form action="j_security_check" method="post">
             <table>
                 <tr>
                     <td>Password:</td>
                     <td><input type="password" name="j_password"/></td>
                 </tr>
                 <tr>
                     <td>Username:</td>
                     <td><input type="text" name="j_username"/></td>
                 </tr>
                 <tr>
                     <td></td>
                     <td><input type="submit" name="LOGIN"/></td>
                 </tr>
             </table>
         </form>
    </body>
</html>
