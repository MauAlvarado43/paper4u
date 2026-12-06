package Controller;

public class Product {

    //Objetos que siempre va a tener un producto :3
    
    int Id_pro,Id_tpo,Id_des,Id_unm,Id_neg,Can_ivt;
    String Nom_pro,Fec_ivt;
    float Pre_com,Pre_ven;

    public int getId_pro() {
        return Id_pro;
    }

    public void setId_pro(int Id_pro) {
        this.Id_pro = Id_pro;
    }

    public int getId_tpo() {
        return Id_tpo;
    }

    public void setId_tpo(int Id_tpo) {
        this.Id_tpo = Id_tpo;
    }

    public int getId_des() {
        return Id_des;
    }

    public void setId_des(int Id_des) {
        this.Id_des = Id_des;
    }

    public int getId_unm() {
        return Id_unm;
    }

    public void setId_unm(int Id_unm) {
        this.Id_unm = Id_unm;
    }

    public int getId_neg() {
        return Id_neg;
    }

    public void setId_neg(int Id_neg) {
        this.Id_neg = Id_neg;
    }

    public int getCan_ivt() {
        return Can_ivt;
    }

    public void setCan_ivt(int Can_ivt) {
        this.Can_ivt = Can_ivt;
    }

    public String getNom_pro() {
        return Nom_pro;
    }

    public void setNom_pro(String Nom_pro) {
        this.Nom_pro = Nom_pro;
    }

    public String getFec_ivt() {
        return Fec_ivt;
    }

    public void setFec_ivt(String Fec_ivt) {
        this.Fec_ivt = Fec_ivt;
    }

    public float getPre_com() {
        return Pre_com;
    }

    public void setPre_com(float Pre_com) {
        this.Pre_com = Pre_com;
    }

    public float getPre_ven() {
        return Pre_ven;
    }

    public void setPre_ven(float Pre_ven) {
        this.Pre_ven = Pre_ven;
    }
    
}
