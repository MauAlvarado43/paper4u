package Controller;

import javax.servlet.http.HttpSession;

public class User {
    
//Objeto usuario, el cual siempre debe tener los siguientes atributos
    
    String user,email,password;
    int level;
    HttpSession session;
    
//Getters y setters de los usuarios
    
    public String getUser() {
        return user;
    }

    public void setUser(String user) {
        this.user = user;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public int getLevel() {
        return level;
    }

    public void setLevel(int level) {
        this.level = level;
    }

    public HttpSession getSession() {
        return session;
    }

    public void setSession(HttpSession session) {
        this.session = session;
    }
    
    
    
}
