package za.ac.tut.web;
import java.io.IOException;
import java.util.Date;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import za.ac.tut.EncrytionMessageSessionBeanLocal;
import za.ac.tut.web.bl.MessageFacadeLocal;

public class EncryptMessageServlet extends HttpServlet {
    @EJB MessageFacadeLocal mfl;
    @EJB EncrytionMessageSessionBeanLocal gfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
        HttpSession session = request.getSession();
        String message = request.getParameter("message");
        
        String messages= gfl.encryptMessage(message);
        Long id = (Long)session.getAttribute("id");
        Integer length = messages.getBytes().length;
        
        Message msg = createMessage(messages, id, length);
        mfl.create(msg);
        
        RequestDispatcher disp = request.getRequestDispatcher("plain_message_outcome.jsp");
        disp.forward(request, response);
    }
    private Message createMessage(String messages,Long  id,Integer length)
    {
        Message message = new Message();
        message.setCreationDate(new Date());
        message.setIdNo(id);
        message.setLength(length);
        message.setMessage(messages);
        return message;
    }
}
