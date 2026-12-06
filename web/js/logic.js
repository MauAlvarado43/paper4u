function validate(num){
    if(num==1){
    var bool = false;
//Validar el login
        if(document.getElementById("user").value !== null && document.getElementById("user").value !== undefined && document.getElementById("user").value !== ""){
            if(document.getElementById("password").value !== null && document.getElementById("password").value !== undefined && document.getElementById("password").value !== ""){
                $.ajax({
                url: "http://localhost:8010/PHPP2U/verify.php",
                type: "POST",
                async: false,
                data: {password:document.getElementById("password").value,user:document.getElementById("user").value},
                success:function(response){ 
                        if(response=="yes"){
                            bool =true;
                        }
                        else if(response=="incorrect"){
                            alert("El usuario y la contraseña no coinciden");
                        }
                        else{
                            alert("El usuario no existe");
                        }
                    }
                });
            }
            else{
                alert("Ingrese una contraseña");return false;
            }
        }
        else{
            alert("Ingrese un usuario");return false;
        }
    if(bool){return true;}
    else{return false;}
    }
    else if(num==2){
//Validar registro
        if(document.getElementById("user").value !== null && document.getElementById("user").value !== undefined && document.getElementById("user").value !== ""){
            if(document.getElementById("password").value !== null && document.getElementById("password").value !== undefined && document.getElementById("password").value !== ""){
                if(document.getElementById("email").value !== null && document.getElementById("email").value !== undefined && document.getElementById("email").value !==  ""){
                    if(permiso1 == 0){
                        if(permiso2 == 0){
                            
                                return true; 
                            }else{
                                alert("El nombre de usuario ya está registrado, ingrese otro");return false;
                            }
                        }else{
                             alert("El correo ya está registrado, ingrese otro");return false;
                        }        	
                    }
                    else{
                        alert("Ingrese un correo electrónico");return false;
                    }
            }
            else{
                alert("Ingrese una contraseña");return false;
            }
        }
        else{
            alert("Ingrese un nombre de usuario");return false;
        }
    }
}
//Validar solo letras para un campo de texto
function validateL(e,field){
    
  key = e.keyCode ? e.keyCode : e.which;
  campo = field.value;

  if ((key >= 65 && key <= 90) || ( key >= 97 && key <= 122 ) || key == 225 || key == 233 || key == 237 || key == 243 || key == 250  || key == 241 || key == 209 || key == 193 || key == 201 || key == 205 || key == 211 || key == 218) return true

  if(key==8) return true;
    
  if (key == 32 && field.value == "") return false;

  if (key == 32 && campo.substring(campo.length-1,campo.length) == " ") return false;

  if (key == 32 && field.value.substring(0,field.value.length) != " ") return true;

  else return false;
}
//Validar números enteros
function validateN(e,field){
var keyboard = (document.all) ? e.keyCode : e.which;
if(keyboard == 8) return true;
if(field.value>9999)return false;
else
var patron = /[0-9]/;
var test = String.fromCharCode(keyboard);
return patron.test(test);
}
//Validar información del usuario
function validateC(e,field){
var keyboard = (document.all) ? e.keyCode : e.which;
var patron = /[A-Za-z0-9ñçáéíóú@_.\s]/;
var test = String.fromCharCode(keyboard);
return patron.test(test);
}
function validatePoint(evt,input){
    // Backspace = 8, Enter = 13, ‘0′ = 48, ‘9′ = 57, ‘.’ = 46, ‘-’ = 43
    var key = window.Event ? evt.which : evt.keyCode;    
    var chark = String.fromCharCode(key);
    var tempValue = input.value+chark;
    if(tempValue.indexOf(".") == -1 && key == 46) return false;
    if(key >= 48 && key <= 57){
        if(parseFloat(tempValue)>100000) return false;
        if(filter(tempValue)=== false){
            return false;
        }else{       
            return true;
        }
    }else{
          if(key == 8 || key == 13 || key == 0) {     
              return true;              
          }else if(key == 46){
                if(filter(tempValue)=== false){
                    return false;
                }else{       
                    return true;
                }
          }else{
              return false;
          }
    }
}
function filter(__val__){
    var preg = /^([0-9]+\.?[0-9]{0,2})$/; 
    if(preg.test(__val__) === true){
        return true;
    }else{
       return false;
    }
    
}
//Función general para confirmar una eliminación
function eliminate(){
  
    var bol = false;
    var str = confirm("¿Estás seguro?");
  
    if(str==true){return true;}
        else{return false;}
}
//Ejecutar el php que guarda el marcador
function saveZone(x,y,dsp){
    if(dsp==""){}else{
    $.ajax({
        data:{x:x,y:y,description:dsp},
        url:"http://localhost:8010/PHPP2U/addMarker.php",
        type:"POST",
        success:function(response){}
    });
}
}
//Ejecutar el php que actualiza el marcador
function updateZone(x,y,dsp){
    $.ajax({
        data:{x:x,y:y,description:dsp},
        url:"http://localhost:8010/PHPP2U/updateMarker.php",
        type:"POST",
        success:function(response){}
    });
}
//Ejecutar el php que elimina el marcador
function deleteZone(dps){
    $.ajax({
        data:{description:dps},
        url:"http://localhost:8010/PHPP2U/removeMarker.php",
        type:"POST",
        success:function(response){
        }
    });
}
//Que no puedan abrir inspeccionar elemento >:v
 document.onContextMenu = function(){return false};
 document.onkeydown = function(e) {
    if(e.keyCode == 123) {
     return false;
    }
    if(e.ctrlKey && e.shiftKey && e.keyCode == 'I'.charCodeAt(0)){
     return false;
    }
    if(e.ctrlKey && e.shiftKey && e.keyCode == 'J'.charCodeAt(0)){
     return false;
    }
    if(e.ctrlKey && e.keyCode == 'U'.charCodeAt(0)){
     return false;
    }

    if(e.ctrlKey && e.shiftKey && e.keyCode == 'C'.charCodeAt(0)){
     return false;
    }      
 }
 
//Encriptar la contraseña con un hash y guardarla
function password(user){
        $.ajax({
                url: "http://localhost:8010/PHPP2U/encript.php",
                type: "POST",
                data: {password:"user"},
                success:function(response){   
                    $.ajax({
                        url: "http://localhost:8010/PHPP2U/modifyPassword.php",
                        type: "POST",
                        data:{password: response,user: user},
                        success:function(res){
                            alert("Contraseña modificada");
                        }
                    });
                    }
        });
    }      
//Hacer usuario administrador   
function newAdmin(user){
        $.ajax({
                url: "http://localhost:8010/PHPP2U/newAdmin.php",
                type: "POST",
                data:{user: user},
                success:function(response){ 
                    alert(response);
                    }
        });
        $(getUser());
    }
//Eliminar usuario
function removeUser(user){
        $.ajax({
                url: "http://localhost:8010/PHPP2U/removeUser.php",
                type: "POST",
                data:{user: user},
                async:false,
                success:function(response){ 
                    location.reload();
                    }
        });
        $(getUser());
    } 
//Obtener los usuarios que cumplan la condición del campo de búsqueda
function getUser(dataUser,type)
{
    if(type==undefined){
        type="all";
    }
    if(dataUser==undefined){
        dataUser = "";
    }
    $.ajax({
        url : 'http://localhost:8010/PHPP2U/showUsers.php',
        type : 'POST',
        dataType : 'html',
        data : { data: dataUser,type:type},
        })
 
    .done(function(result){
        $("#table").html(result);
    })
}
 var cont = 0.0;
//Enviar los resultados del captcha a google, obtener el JSON de la respuesta y verificarlo
function onResponse(){
            var g = grecaptcha.getResponse();
            $.ajax({
                url: "http://localhost:8010/PHPP2U/captcha.php",
                type: "POST",
                data: {"g-recaptcha-response": g},
                success:function(response){ 
                        var obj = $.parseJSON(response);
                        if(obj['success']==true){
                            document.getElementById("send").disabled = false;
                        }
                    }
            });
        }
//Verificar que el email no esté registrado
var permiso1 = 1;
var permiso2 = 1;
function checkEmail(){
            var email = document.getElementById("email").value;
                $.ajax({
                url: "http://localhost:8010/PHPP2U/verifyEmail.php",
                type: "POST",
                data: {email: email},
                success:function(response){ 
                    if(response==1){$("#msgEmail").html("<font color='#FFFF00'><h5>El correo ya está registrado, prueba con otro</h3></font>");permiso1 = 1;}
                    else if(response==2){$("#msgEmail").html("<font color='#FFFF00'><h5>Ingrese un correo válido</h3></font>");permiso1 = 1;}
                    else{$("#msgEmail").html("<font color='#81F79F'><h5>El correo está disponible</h3></font>");permiso1 = 0;}
                }
            });
        }
//Verificar que el nombre de usuario no esté registrado
function checkUser(){
            var user = document.getElementById("user").value;
            $.ajax({
                url: "http://localhost:8010/PHPP2U/verifyUser.php",
                type: "POST",
                data: {user: user},
                success:function(response){ 
                    if(response==2){$("#msgUser").html("<font color='#FFFF00'><h5>Ingrese un nombre de usuario</h5></font>");permiso2=1;}
                    else if(response==1){$("#msgUser").html("<font color=#FFFF00'><h5 >El nombre de usuario ya está registrado, prueba con otro</h3></font>");permiso2 = 1;}
                    else{$("#msgUser").html("<font color='#81F79F'><h5>El nombre de usuario está disponible</h3></font>");permiso2 = 0;}
                }
            });
            
        }
//El detallito del ojo :3
function eye(){
            if(cont%2==0){
            document.getElementById('view').src='img/close.png';
            }
            else{
            document.getElementById('view').src='img/view.png';
            }
            cont++;
            return false;
        }
//Realizar la búsqueda al escribir 
function um(){
    var search = document.getElementById("parameterum").value;
    if (search != "")
    {
        getUM(search);
    }
    else
        {
            getUM();
        }
}
function cat(){
    var search = document.getElementById("parametercat").value;
    if (search != "")
    {
        getTP(search);
    }
    else
        {
            getTP();
        }
}

function priceSub(field,price,q,quantity,f){
    var p = price*q;
    $("#"+field).val(p);
    total = 0;
    for(var i=0;i<cont;i++){
        total = parseFloat(total) + parseFloat(document.getElementById("sub"+i).value);
    }
    if(q>quantity){
        p = price*quantity;
        $("#"+field).val(p);
        f.value = quantity;
        total = 0;
        for(var i=0;i<cont;i++){
        total = parseFloat(total) + parseFloat(document.getElementById("sub"+i).value);
        }
    }
    document.getElementById("totalS").value = total;
}
function encrypt(){
    $.ajax({
        url: "http://localhost:8010/PHPP2U/encript.php",
        type: "POST",
        data:{"password": document.getElementById("password").value},
        success:function(response){  
              document.getElementById("pp").value = response;
            }
});
}
function insertProduct(){
    var p1 = document.getElementById('Pre_ven').value;
    var p2 = document.getElementById('Pre_com').value;
    var name = document.getElementById('Nom_pro').value;
    var cant = document.getElementById('Can_ivt').value;
    var unm = document.getElementById('Id_unm').value;
    var tpo = document.getElementById('Id_tpo').value;
    var dsp = document.getElementById('Id_des').value;
    var bool = true;
    if(p2>p1){
        var r = confirm('¿Estás seguro que compras el producto más caro de lo que lo vendes?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(p1==p2){
        var r = confirm('¿Estás seguro que compras al mismo precio de lo que lo vendes?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(name==''){
        alert('No has ingresado un nombre');
        bool = false;
        return false;
    }
    if(p1==''){
        alert('No has ingresado un precio de venta');
        bool = false;
        return false;
    }
    if(p1==0){
        var r = confirm('¿Estás seguro que el producto lo vendes a $0?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(p2==''){
        alert('No has ingresado un precio de compra');
        bool = false;
        return false;
    }
    if(p2==0){
        var r = confirm('¿Estás seguro que el producto lo compras a $0?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(cant==''){
        alert('No has ingresado una cantidad');
        bool = false;
        return false;
    }
    if(cant==0){
        var r = confirm('¿Estás seguro en guardar un producto sin cantidad?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(unm=='Medida' || unm==''){
        alert('No has ingresado una unidad de medida para el producto, si no tienes crea una');
        bool = false;
        return false;
    }
    if(dps==''){
        alert('No has ingresado una descripción del producto');
        bool = false;
        return false;
    }
    if(tpo=='Categoría' || tpo==''){
        alert('No has ingresado una categoría para el producto, si no tienes crea una');
        bool = false;
        return false;
    }
                        
    if(bool == true){
        return true;
    }
    else{
        return false;
    }
}
function modifyProducttt(){
    var p1 = document.getElementById('priceVen').value;
    var p2 = document.getElementById('priceCom').value;
    var name = document.getElementById('nameProduct').value;
    var cant = document.getElementById('quantity').value;
    var unm = document.getElementById('uM').value;
    var tpo = document.getElementById('tPO').value;
    var dsp = document.getElementById('description').value;
    var bool = true;
    if(p2>p1){
        var r = confirm('¿Estás seguro que compras el producto más caro de lo que lo vendes?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(p1==p2){
        var r = confirm('¿Estás seguro que compras al mismo precio de lo que lo vendes?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(name==''){
        alert('No has ingresado un nombre');
        bool = false;
        return false;
    }
    if(p1==''){
        alert('No has ingresado un precio de venta');
        bool = false;
        return false;
    }
    if(p1==0){
        var r = confirm('¿Estás seguro que el producto lo vendes a $0?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(p2==''){
        alert('No has ingresado un precio de compra');
        bool = false;
        return false;
    }
    if(p2==0){
        var r = confirm('¿Estás seguro que el producto lo compras a $0?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(cant==''){
        alert('No has ingresado una cantidad');
        bool = false;
        return false;
    }
    if(cant==0){
        var r = confirm('¿Estás seguro en guardar un producto sin cantidad?');
        if(r==true){
            bool = true;
        }
        else{
        bool = false;
        return false;
        }
    }
    if(unm=='Medida' || unm==''){
        alert('No has ingresado una unidad de medida para el producto, si no tienes crea una');
        bool = false;
        return false;
    }
    if(dps==''){
        alert('No has ingresado una descripción del producto');
        bool = false;
        return false;
    }
    if(tpo=='Categoría' || tpo==''){
        alert('No has ingresado una categoría para el producto, si no tienes crea una');
        bool = false;
        return false;
    }
                        
    if(bool == true){
        return true;
    }
    else{
        return false;
    }
}