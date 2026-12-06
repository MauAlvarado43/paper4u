package Controller;

import java.util.Random;

public class Email {
//Generar el código de verificación   
    public String randomString(){
    String[] characters = {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","Ñ","O","P","Q","R","S","T","U","V",
                           "W","X","Y","Z","a","b","c","d","e","f","g","h","i","j","k","l","m","n","ñ","o","p","q","r",
                           "s","t","u","v","w","x","y","z","0","1","2","3","4","5","6","7","8","9","0"};
    Random random = new Random();
    String code = "";
    for(int i=0;i<6;i++){
        
        int j = random.nextInt(65);
        code = code + characters[j];
        
    }
    
    return code;
    
    }
    
}
