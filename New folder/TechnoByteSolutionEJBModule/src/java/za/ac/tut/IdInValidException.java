package za.ac.tut;
import javax.ejb.EJBException;

public class IdInValidException extends EJBException 
{
    public IdInValidException(String the_id_must_be_3_digit_long) 
    {
        super("the_id_must_be_3_digit_long");
    }
}
