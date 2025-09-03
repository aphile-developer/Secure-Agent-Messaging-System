package za.ac.tut.web.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.web.Message;

@Local
public interface MessageFacadeLocal {

    void create(Message message);

    void edit(Message message);

    void remove(Message message);

    Message find(Object id);

    List<Message> findAll();

    List<Message> findRange(int[] range);

    int count();
    
    public Message getMessage();
}
