package za.ac.tut.web;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.EncrytionMessageSessionBeanLocal;
import za.ac.tut.web.bl.MessageFacadeLocal;

public class DecryptedFormatServlet extends HttpServlet 
{
    @EJB MessageFacadeLocal mfl;
    @EJB EncrytionMessageSessionBeanLocal gfl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
       List<Message>message = mfl.findAll();
       List<String>msg = new ArrayList<>();
       
       for (int i = 0; i < message.size(); i++) 
       {
         msg.add(message.get(i).getMessage());   
       }
       
       List<String>decrypted = new ArrayList<>();
       
       for (int i = 0; i < msg.size(); i++) 
       {
         decrypted.add(gfl.decryptMessage(msg.get(i)));
       }
       request.setAttribute("decrypted", decrypted);
       RequestDispatcher disp = request.getRequestDispatcher("decrypted_format_outcome.jsp");
       disp.forward(request, response);
    }
}
