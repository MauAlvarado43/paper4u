package Controller;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 *
 * @author Mauricio
 */
public class Validate {
    public boolean text(String text)
    {
    Pattern pat = Pattern.compile("[a-zA-ZÀ-ÿ\\u00f1\\u00d1\\s\\n]{1,40}");
    Matcher mat = pat.matcher(text);
        if(mat.matches())
        {
            return true;
        }
        else
        {
            System.out.println(text);
            return false;
        }
    }
    public boolean number(String number)
    {
    Pattern pat = Pattern.compile("[0-9]{1,11}");
    Matcher mat = pat.matcher(number);
        if(mat.matches())
        {
            return true;
        }
        else
        {
            return false;
        }
    }
    public boolean decimal(String number)
    {
    Pattern pat;
    if(number.contains(".")){
    pat = Pattern.compile("[0-9]{1,11}+.{1}+[0-9]{2}");
    }
    else{
    pat = Pattern.compile("[0-9]{1,11}");
    }
    
    Matcher mat = pat.matcher(number);
        if(mat.matches())
        {
            return true;
        }
        else
        {
            return false;
        }
    }
        public boolean both(String text)
    {
    Pattern pat = Pattern.compile("[a-zA-ZÀ-ÿ0-9\\u00f1\\u00d1\\s\\n]{1,40}");
    Matcher mat = pat.matcher(text);
        if(mat.matches())
        {
            return true;
        }
        else
        {
            System.out.println(text);
            return false;
        }
    }
}
