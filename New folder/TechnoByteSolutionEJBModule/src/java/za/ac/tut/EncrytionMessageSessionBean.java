package za.ac.tut;
import javax.ejb.Stateful;
import javax.ejb.Stateless;

@Stateless
public class EncrytionMessageSessionBean implements EncrytionMessageSessionBeanLocal 
{
    public String encryptMessage(String message)
    {
       String newStr = "";
        for (int i = 0; i < message.length(); i++) 
        {
            Character character = message.toLowerCase().charAt(i);
            
            if (character == 'a') 
            {
                newStr += '1';
            }
            else if(character == 'e')
            {
                newStr += '2';
            }
            else if(character == 'i')
            {
                newStr += '3';
            }
            else if(character == 'o')
            {
                newStr += '4';
            }
            else if(character == 'u')
            {
                newStr += '5';
            }
            else
            {
                newStr += character;
            }
        }
        return newStr;  
    }
    
    public String decryptMessage(String message)
    {
         String newStr = "";
        for (int i = 0; i < message.length(); i++) 
        {
            Character character = message.toLowerCase().charAt(i);
            
            if (character == '1') 
            {
                newStr += 'a';
            }
            else if(character == '2')
            {
                newStr += 'e';
            }
            else if(character == '3')
            {
                newStr += 'i';
            }
            else if(character == '4')
            {
                newStr += 'o';
            }
            else if(character == '5')
            {
                newStr += 'u';
            }
            else
            {
                newStr += character;
            }
        }
        return newStr;
    }

    @Override
    public String validId(String idNo) throws IdInValidException
    {
        if (idNo.length()==3) 
        {
            return idNo;
        }
        else
        {
           throw new IdInValidException("The id must be 3 digit long.");  
        }
    }
    
}
