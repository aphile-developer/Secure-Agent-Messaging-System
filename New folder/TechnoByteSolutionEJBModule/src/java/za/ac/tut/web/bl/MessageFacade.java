package za.ac.tut.web.bl;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.web.Message;

@Stateless
public class MessageFacade extends AbstractFacade<Message> implements MessageFacadeLocal {

    @PersistenceContext(unitName = "TechnoByteSolutionEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public MessageFacade() 
    {
        super(Message.class);
    }

    @Override
    public Message getMessage() 
    {
       String queryStr= "SELECT m FROM Message m WHERE m.length = (SELECT MAX(m.length) FROM Message m)";
       Query query = em.createQuery(queryStr);
       query.setMaxResults(1);
       Message message = (Message)query.getSingleResult();
       return message;
    }
}
