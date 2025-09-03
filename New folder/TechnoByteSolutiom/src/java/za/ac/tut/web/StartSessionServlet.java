package za.ac.tut.web;
import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import za.ac.tut.EncrytionMessageSessionBeanLocal;

public class StartSessionServlet extends HttpServlet 
{
    @EJB EncrytionMessageSessionBeanLocal sfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
       HttpSession session = request.getSession(true);
       String name = request.getParameter("name");
       String idNo = request.getParameter("id");
       String valid = sfl.validId(idNo);
       Long id = Long.parseLong(idNo);
       initialiazeSession(name, id, session);
       RequestDispatcher disp = request.getRequestDispatcher("menu.jsp");
       disp.forward(request, response);
    }
    private void initialiazeSession(String name,Long id,HttpSession session)
    {
      session.setAttribute("name", name);
      session.setAttribute("id", id);
    }
    
}
