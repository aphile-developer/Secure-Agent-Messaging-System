package za.ac.tut;
import javax.ejb.Local;
@Local
public interface EncrytionMessageSessionBeanLocal 
{
    public String encryptMessage(String message);
    public String decryptMessage(String message);
    public String validId(String idNo);
}
