<%@page import="Controller.TipoProducto"%>
<%@page import="Controller.Descripcion"%>
<%@page import="Controller.UniMedida"%>
<%@page import="java.util.List"%>
<%@page import="Controller.Product"%>
<%@page import="Controller.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="Controller.UserCommon.InventoryMethods"%>
<!DOCTYPE html>
<%
//Mandar a la ******* al usuario que entre al link directamente
String username = null;
try{
username = request.getSession().getAttribute("id_user").toString();
}catch(Exception e){
response.sendRedirect("login.html");return;
}   
if(username == null){
response.sendRedirect("login.html");return;
}
int level = -1;
try{
level = Integer.parseInt(request.getSession().getAttribute("level").toString());
}catch(Exception e){
response.sendRedirect("login.html");return;
}
if(level == -1){response.sendRedirect("login.html");return;}
if(level != 2){request.getSession().invalidate();response.sendRedirect("login.html");return;}
%>
<%
int id_neg=0;
String name_neg = "";
try{
if(!request.getParameter("name").isEmpty()){
name_neg =  request.getParameter("name");
request.getSession().setAttribute("name_neggg",name_neg);
}
name_neg = request.getSession().getAttribute("name_neggg").toString();
}catch(Exception e){
name_neg = request.getSession().getAttribute("name_neggg").toString();
}
try{
int id_user = Integer.parseInt(request.getSession().getAttribute("id_user").toString());
if(name_neg!=null){
java.sql.Connection con1 = Connection.getConnection();
java.sql.Statement set1 = con1.createStatement();
java.sql.ResultSet rs1 = set1.executeQuery("select * from dnegocio where Nom_neg='"+name_neg+"' and Id_use = "+id_user);
while (rs1.next()){
id_neg = rs1.getInt("Id_neg");
}
request.getSession().setAttribute("id_neg", id_neg);

}else{
id_neg = Integer.parseInt(request.getSession().getAttribute("id_neg").toString());
}
}catch(Exception e){
}

String module = "US";
try{
module = request.getSession().getAttribute("module").toString();
}catch(Exception e){
}
request.getSession().setAttribute("module","US");
%>
<html >
    <head>
        <title>P2U</title>
        <link rel="shortcut icon" href="./img/logo (2).png">
        <meta http-equiv="Content-Type" content="text/html;charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">    
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <link rel="stylesheet" type="text/css" href="css/master.css">
        <link rel="stylesheet" type="text/css" href="css/loadingPage.css">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"
        <!-- Bootstrap CSS CDN -->
        <!-- Our Custom CSS -->
        <link rel="stylesheet" href="css/style5.css">
        <!-- Font Awesome JS -->
        <script defer src="https://use.fontawesome.com/releases/v5.0.13/js/solid.js" integrity="sha384-tzzSw1/Vo+0N5UhStP3bvwWPq+uvzCMfrN1fEFe+xBmv1C/AtVX5K0uZtmcHitFZ" crossorigin="anonymous"></script>
        <script defer src="https://use.fontawesome.com/releases/v5.0.13/js/fontawesome.js" integrity="sha384-6OIrr52G08NpOFSZdxxz1xdNSndlD4vdcf/q2myIUVO0VsqaGHJsB0RaBE01VTOY" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="js/logic.js"></script>
        <script src="js/morris.min.js"></script>
        <script src="http://cdnjs.cloudflare.com/ajax/libs/raphael/2.1.0/raphael-min.js"></script>
        <script>
//Obtener los productos que cumplan la condición del campo de búsqueda
function getProducts()
{
    var nameProduct = document.getElementById("parameter").value;
    var um = document.getElementById("filterUM").value;
    var cat = document.getElementById("filterCAT").value;
    
    if(nameProduct == undefined){nameProduct = "";}
    if(um == undefined){um = "";}
    if(cat == undefined){cat = "";}
    $.ajax({
        url : 'http://localhost:8010/PHPP2U/inventory.php',
        type : 'POST',
        dataType : 'html',
        data : { data: nameProduct,um:um,cat:cat,id_neg:<%= id_neg %>},
        success:function(response){
            $("#table").html(response);
        }
    });
}
//Obtener las unidades de medida
function getUM(dataUM)
{
    $.ajax({
        url : 'http://localhost:8010/PHPP2U/um.php',
        type : 'POST',
        dataType : 'html',
        data : { data: dataUM,id_neg:<%= id_neg %>},
        })
 
    .done(function(result){
        $("#tableum").html(result);
    })
}
//Obtener los tipos de productos
function getTP(dataTP)
{
    $.ajax({
        url : 'http://localhost:8010/PHPP2U/typeProduct.php',
        type : 'POST',
        dataType : 'html',
        data : { data: dataTP,id_neg:<%= id_neg %>},
        })
 
    .done(function(result){
        $("#tabletp").html(result);
    })
}
//Obtener los productos a vender
function getPS()
{
    var nameProduct = document.getElementById("parameterSell").value;
    var um = document.getElementById("filterUMS").value;
    var cat = document.getElementById("filterCATS").value;
    
    if(nameProduct == undefined){nameProduct = "";}
    if(um == undefined){um = "";}
    if(cat == undefined){cat = "";}
    
    $.ajax({
        url : 'http://localhost:8010/PHPP2U/sellProducts.php',
        type : 'POST',
        dataType : 'html',
        data : { data: nameProduct,um:um,cat:cat,id_neg:<%= id_neg %>},
        success:function(response){
            $("#tableSell").html(response);
        }
    });
   
}
//Mostrar el formulario de modificar un producto
function modifyProduct( id,name, priceven,  pricecom,  quantity,  um,  dsp,  tpo){
    $('#modifyInventory').show();
    document.getElementById("oldNameProduct").value = id;
    document.getElementById("nameProduct").value = name;
    document.getElementById("priceVen").value = priceven;
    document.getElementById("priceCom").value = pricecom;
    document.getElementById("quantity").value = quantity;
    document.getElementById("uM").value = um;
    document.getElementById("description").value = dsp; 
    document.getElementById("tPO").value = tpo;
}
//Mostrar el formulario de modificar una unidad de medida
function modifyUM(name,id){
    $('#modifyUM').show();
    document.getElementById("Id_UM").value = id;
    document.getElementById("Nom_UM").value = name;
}
//Mostrar el formulario de modificar una categoría
function modifyCat(name,ids){
    $('#modifyCAT').show();
    document.getElementById("Id_TPO").value = ids;
    document.getElementById("NTPO").value = name;
}
//Este array lo que hace es guardar el id del field de los productos que ya están en el 'ticket'
var strings = [];
var total = 0;
//Añadir una columna al 'ticket'
function addRow(name,quantity,price,field,UM){
    var str = "name"+cont;
    var row =   "<tr id='"+str+"'>\n\
                <td><input type='text' id='nameS"+cont+"' style='border:0;' value='"+name+"' readonly='readonly'></td>\n\
                <td>$<input type='text' id='priceS"+cont+"' style='border:0;' value='"+price+"' readonly='readonly'></td>\n\
                <td><input type='textr' id='qS"+cont+"' style='width:100px;' min='0' max='"+quantity+"' value='0' onchange=priceSub('sub"+cont+"',"+price+",this.value,"+quantity+",this) onkeyup=priceSub('sub"+cont+"',"+price+",this.value,"+quantity+",this); onkeypress= \"return validateN(event,this);\"></td>\n\
                <td><input type='text' id='umS"+cont+"' style='border:0;' value='"+quantity+"' readonly='readonly'></td>\n\
                <td>$<input type='text' id='sub"+cont+"' style='border:0;'  value='"+price+"' readonly='readonly'></td>\n\
                <td><input type='button' value='Quitar' class='reg_pro_submit' onclick=\"quitRow('sub"+cont+"','"+field+"',"+price+");\"></td>\n\
                </tr>";
    $("#pS tbody").append(row);
    strings[cont] = field;
    $("#"+field).remove();
    total=0;
        for(var i=0;i<cont+1;i++){
        var st = "sub"+i;
        total = parseFloat(total) + parseFloat(document.getElementById(st).value);
    }
    
    document.getElementById("totalS").value = total;
    cont++;
    document.getElementById("save").disabled=false;
}
//Quitar las columnas del 'ticket'
function quitRow(field,str,value){
    $("#"+field).closest('tr').remove();
    for(var i=0 in strings){
        if(strings[i]==str){
            strings.splice(i,1);
        }
    }
    cont--;
    if(cont==0){
            document.getElementById("save").disabled=true;
    }
    total=0;
    for(var i=0;i<cont;i++){
        total = parseFloat(total) + parseFloat(document.getElementById("sub"+i).value);
    }
    if(cont==0){total = 0;}
    document.getElementById("totalS").value = total;
    sp();
}
function saveSell(){
    var date = new Date();
    var day = date.getDate();
    var year = date.getFullYear();
    var month = date.getMonth()+1;
    var hours = date.getHours();
    var minutes = date.getMinutes();
    var seconds = date.getSeconds();
    var now = year+"-"+month+"-"+day;
    var rightN = hours+":"+minutes+":"+seconds;
    for(var i=0;i<cont;i++){
    console.log("nameS"+i);
    var name = document.getElementById("nameS"+i).value;
    var q = document.getElementById("qS"+i).value;
    var price = document.getElementById("priceS"+i).value;
    var subtotal = document.getElementById("sub"+i).value;
    var tot = document.getElementById("totalS").value;
    var quantity = document.getElementById("umS"+i).value;
    var remaining = quantity - q;
    if(remaining<0){
        $("#sub"+i).closest('tr').remove();
    }else{
        $.ajax({
        url:'http://localhost:8010/PHPP2U/saveSell.php',
        type : 'POST',
        dataType : 'html',
        async:false,
        data:{name:name,price:price,q:q,sub:subtotal,today:now,hour:rightN,id_neg:<%= id_neg %>,qt:remaining},
        success:function(response){
        $("#sub"+i).closest('tr').remove();
        }  
    });
    }
    }
    strings = [];
    total=0;
    getProducts();
    getPS();
    cont=0;
    document.getElementById("totalS").value = total;
}
//Graficar por producto
function graph(){
    if(document.getElementById("psR").value=="Seleccione"){return false;}
    else if(document.getElementById("days").value=="Seleccione"){return false;}
    else{
        var cant = 0;
        if(document.getElementById("days").value=="Últimos 7 días"){cant = 7;}
        else if(document.getElementById("days").value=="Últimos 15 días"){cant = 15;}
        else if(document.getElementById("days").value=="Últimos 30 días"){cant = 30;}
        $.ajax({
        url:'http://localhost:8010/PHPP2U/daysSellProducts.php',
        type : 'POST',
        data:{id_neg : <%= id_neg %>,name:document.getElementById("psR").value,cant:cant},
        dataType : 'html',
        async:false,
        success:function(response){
        if(response==""){
            $("#bestSellers").text("");
            $("#bestSellers").text("Todavía no se han registrado ventas");
        }
        else{
        var txt = response;
        var array = txt.split("/");
        var json=[];
            for(var j = 0 in array){
                var st = array[j].split(",");
                json.push({
                        "x":st[2],
                        "y":st[1]
                    });

            $("#bestSellers").text("");
            Morris.Bar({
                element: 'bestSellers',
                axes: true,
                data:json,
                xkey: 'x',
                ykeys: ['y'],
                labels: document.getElementById("psR").value,
                barColors: ['#848484'],
                lineWidth: '3px',
                resize: true
                });
            }
        }
        }  
        });
        }
}
//Graficar ganancias vs pérdidas
function graph2(){
    if(document.getElementById("dayso").value=="Seleccione"){return false;}
    else{
        var cant = 0;
        if(document.getElementById("dayso").value=="Últimos 7 días"){cant = 7;}
        else if(document.getElementById("dayso").value=="Últimos 15 días"){cant = 15;}
        else if(document.getElementById("dayso").value=="Últimos 30 días"){cant = 30;}
        $.ajax({
        url:'http://localhost:8010/PHPP2U/totalEarnings.php',
        type : 'POST',
        data:{id_neg : <%= id_neg %>,cant:cant},
        dataType : 'html',
        async:false,
        success:function(response){
        if(response==""){
            $("#BSG").text("");
            $("#BSG").text("Todavía no se han registrado ventas");
        }
        else{
        var txt = response;
        var array = txt.split("/");
        var json=[];
        var dat = new Date();
        var day = ""+dat.getDate();
        var year = ""+dat.getFullYear();
        var month = ""+(dat.getMonth()+1);
        var date = "";
        if(day<10){day = "0"+day;}
        if(month<10){month = "0"+month;}
        date=year+"-"+month+"-"+day;
        var counter=0;
        var number=0;
        var lose = 0;
        var text = "Inicio";
        for(var j = 0 in array){
            var st = array[j].split(",");
            var num = parseInt(st[1]);
            if(date!=st[2]){
                if(number<0){
                    number=0;
                }
                date = st[2];
                counter++;
                json.push({
                'x':text,
                'y':number,
                'z':lose
                });
                number = 0;
                lose = 0;
            }
                text = st[2];
                lose = lose + parseFloat(st[3]);
                number = number + num; 
            
            if(counter==cant){break;}
        }
        if(number<0){
        number=0;
        }
        json.push({
                'x':text,
                'y':number,
                'z':lose
        });

        $("#BSG").text("");
        new Morris.Line({
        element: 'BSG',
        parseTime: false,
        xLabelMargin: 10,
        axes:true,
        preUnits:'$',
        data:json,
        xkey: 'x',
        ykeys: ['y','z'],
        labels: ['Ganancias ','Pérdidas'],
        lineColors:['#58ACFA','#FA5858'],
        resize: true
        });
        }  
    }
        });
        }
}
//Graficar la tabla del top de productos
function tableTopP(){
    var canty = 0;
    if(document.getElementById("daysoo").value=="Seleccione"){return false;}
    else{
        if(document.getElementById("daysoo").value=="Últimos 7 días"){canty = 7;}
        else if(document.getElementById("daysoo").value=="Últimos 15 días"){canty = 15;}
        else if(document.getElementById("daysoo").value=="Últimos 30 días"){canty = 30;}
        $.ajax({
        url:'http://localhost:8010/PHPP2U/bestSellProducts.php',
        type : 'POST',
        data:{id_neg : <%= id_neg %>,name:document.getElementById("psR").value,cant:canty},
        dataType : 'html',
        async:false,
        success:function(response){
        $("#BPP").text("");
        $("#BPP").append(response);
          
        }
        });
        }
}
        </script>
    </head>
    <%if(module.equals("US")){%>
    <body style="zoom: 85%;" onload="
        $(getPS());
        $(getProducts());
        $(getTP());
        $(getUM());
        $('#modifyInventory').hide();
        $('#modifyUM').hide();
        $('#modifyCAT').hide();
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').show();$('#iB').prop('disabled', true);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        
    ">
    <%}else if(module.equals("CT")){%>
    <body style="zoom: 85%;" onload="
        $(getPS());
        $(getProducts());
        $(getTP());
        $(getUM());
        $('#modifyInventory').hide();
        $('#modifyUM').hide();
        $('#modifyCAT').hide();
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').show();$('#cB').prop('disabled', true);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
    ">
    <%}else if(module.equals("CU")){%>
    <body style="zoom: 85%;" onload="
        $(getPS());
        $(getProducts());
        $(getTP());
        $(getUM());
        $('#modifyInventory').hide();
        $('#modifyUM').hide();
        $('#modifyCAT').hide();
        $('#um').show();$('#umB').prop('disabled', true);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
    ">
    <%}else if(module.equals("CP")){%>
    <body style="zoom: 85%;" onload="
        $(getPS());
        $(getProducts());
        $(getTP());
        $(getUM());
        $('#modifyInventory').hide();
        $('#modifyUM').hide();
        $('#modifyCAT').hide();
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').show();$('#iB').prop('disabled', true);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
          "><%}else if(module.equals("")){%>
    <body style="zoom: 85%;" onload="$('#graphics').hide();$('#um').hide();$('#cat').hide();$('#inventory').hide();$('#sell').hide();$('#modifyInventory').hide();$('#modifyUM').hide();$('#modifyCAT').hide();$('#bestSells').hide();$(getProducts());$(getTP());$(getUM());$(getPS());">
<%}else{%>    <body onload="$('#graphics').hide();$('#um').hide();$('#cat').hide();$('#inventory').hide();$('#sell').hide();$('#modifyInventory').hide();$('#modifyUM').hide();$('#modifyCAT').hide();$('#bestSells').hide();$(getProducts());$(getTP());$(getUM());$(getPS());">
<%}%> 
<%
java.sql.Connection conn = Connection.getConnection();
java.sql.Statement sett = conn.createStatement();
java.sql.ResultSet rsr = sett.executeQuery("select * from cunidad_medida where id_neg="+id_neg);
int cunidad = 0;
int ctipo = 0;
int can_neg = 0;
int canpro = 0;
int ventas = 0;
while(rsr.next()){
    cunidad++;
}

sett = conn.createStatement();
rsr = sett.executeQuery("select * from ctipo_producto where id_neg="+id_neg);
while(rsr.next()){
    ctipo++;
}
sett = conn.createStatement();
rsr = sett.executeQuery("select * from musuario where Id_use = "+username);
while(rsr.next()){
    can_neg = rsr.getInt("Can_neg");
}
sett = conn.createStatement();
rsr = sett.executeQuery("select * from mproducto where Id_neg = "+id_neg);
while(rsr.next()){
    canpro++;
}
sett = conn.createStatement();
rsr = sett.executeQuery("select * from eventa natural join mproducto where Id_neg = "+id_neg);
while(rsr.next()){
    ventas++;
}
if(cunidad==0 && can_neg==1){
%>
<div style="background-color: #7386D5;z-index: 1000;position: absolute;
        width: 250px;
        height: 220px;
    	top: 35%;
	left: 50%;
        color:#6d7fcc;
        border-radius: 3px;
        text-align: center;
        " id="cunidad-tutorial">
    <p style="color: #fff;">
        
        Antes que nada, cree una unidad de medida,<br>
        puede crearla siempre que usted quiera en la<br>
        pestaña de Unidades de Medida<br>
       
    </p>
    <a class="ok" onclick="$('#cunidad-tutorial').hide();$('#back').hide();
        $('#um').show();$('#umB').prop('disabled', true);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
       ">&nbsp&nbsp&nbspOk&nbsp&nbsp&nbsp</a>
</div>
<div id="back" style="
     width: 100%;
     height: 100%;
     position: fixed;
     background-color: #000;
     z-index: 999;
     opacity: .3;
     "></div>
<%
}else if(ctipo==0 && can_neg==1){
%>
<div style="background-color: #7386D5;z-index: 1000;position: absolute;
        width: 250px;
        height: 200px;
    	top: 35%;
	left: 50%;
        color:#6d7fcc;
        border-radius: 3px;
        text-align: center;
        " id="cunidad-tutorial">
    <p style="color: #fff;">
        
        Ahora, cree una categoría para sus productos,<br>
        siempre puede crear una en la pestaña de <br>
        Categorías<br>
       
    </p>
    <a class="ok" onclick="$('#cunidad-tutorial').hide();$('#back').hide();
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').show();$('#cB').prop('disabled', true);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
       ">&nbsp&nbsp&nbspOk&nbsp&nbsp&nbsp</a>
</div>
<div id="back" style="
     width: 100%;
     height: 100%;
     position: fixed;
     background-color: #000;
     z-index: 999;
     opacity: .3;
     "></div>
<%
}else if(canpro==0 && can_neg==1){
%>
<script>
    $('#uno').hide();
</script>
<div style="background-color: #7386D5;z-index: 1001;position: absolute;
        width: 250px;
        height: 250px;
    	top: 35%;
	left: 50%;
        color:#6d7fcc;
        border-radius: 3px;
        text-align: center;
        " id="cunidad-tutorial">
    <p style="color: #fff;">
        
        Por último ingrese sus productos.<br>
        puedes acceder siempre que quieras<br>
        a este menú desde la pestaña de <br>
        inventario
       
    </p>
    <a class="ok" onclick="$('#cunidad-tutorial').hide();$('#uno').show();">
        &nbsp&nbsp&nbspOk&nbsp&nbsp&nbsp
    </a>
</div>
<div style="background-color: #7386D5;z-index: 1000;position: absolute;
        width: 340px;
        height: 240px;
    	top: 39%;
	left: 46.5%;
        color:#6d7fcc;
        border-radius: 3px;
        text-align: center;
        display: none;
        " id="uno">
    <p style="color: #fff;">
        
        Para guardar un producto, tienes que<br>
        ingresar su nombre, el precio a que lo<br>
        compras, el precio al que lo vendes, la <br>
        cantidad, una pequeña descripción, <br>
        unidad de medida y la categoría <br>
        (estas ultimas creadas previamente)
       
    </p>
    <a class="ok" onclick="$('#uno').hide();$('#back').hide();
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').show();$('#iB').prop('disabled', true);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
       ">&nbsp&nbsp&nbspOk&nbsp&nbsp&nbsp</a>
</div>

<div id="back" style="
     width: 100%;
     height: 100%;
     position: fixed;
     background-color: #000;
     z-index: 999;
     opacity: .3; 
     "></div>
<%
}
%>

    <style>
    a:hover
    {
        cursor: pointer;
    }
    </style>

    <div class="wrapper">
        <!-- Sidebar Holder -->
        <nav id="sidebar">
            <div class="sidebar-header">
                <h1>P2U</h1>
                <h5>PAPER TO YOU</h5>
            </div>

            <ul class="list-unstyled components">
                <p><%= new String(name_neg.getBytes(),"UTF-8") %></p>
                <li>
                    <a id="iB" onclick="
		$('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').show();$('#iB').prop('disabled', true);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();">
                    Productos</a>
                </li>
                <li>
                    <a id="umB" onclick="
        $('#um').show();$('#umB').prop('disabled', true);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();">
                        Unidades de Medida
                    </a>
                </li>
                <li>
                    <a id="cB" onclick="
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').show();$('#cB').prop('disabled', true);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
        ">
                        Categorias
                    </a>
                </li>
                
                <li>  
                    <a href="#pageSubmenu" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle">Ventas</a>
                    <ul class="collapse list-unstyled" id="pageSubmenu">
                        <li>
                            <a id="sB" onclick="
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').show();$('#sB').prop('disabled', true);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
        ">Ventas</a>
                        </li>
                        <li>
                            <a id="gB" onclick="
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').show();$('#gB').prop('disabled', true);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
        ">Ventas por producto</a>
                        </li>
                    </ul>
                </li>
                <li>
                    <a id="BS" onclick="
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').show();$('#BS').prop('disabled', true);
        $('#bestProducts').hide();$('#TPPP').prop('disabled', false);
        $('#modifyInventory').hide();
        ">Ganancias por dia</a>
                </li>
                <li>
        <a id="TPPP" onclick="
        $('#um').hide();$('#umB').prop('disabled', false);
        $('#cat').hide();$('#cB').prop('disabled', false);
        $('#inventory').hide();$('#iB').prop('disabled', false);
        $('#sell').hide();$('#sB').prop('disabled', false);
        $('#graphics').hide();$('#gB').prop('disabled', false);
        $('#bestSells').hide();$('#BS').prop('disabled', false);
        $('#bestProducts').show();$('#TPPP').prop('disabled', true);
        $('#modifyInventory').hide();
        ">Productos mas vendidos</a>
                </li>

            </ul>

            <ul class="list-unstyled CTAs">
                <li style="list-style:none;">
                    <a href="commonIndex.jsp" class="download">Inicio</a>
                </li>
                <li style="list-style:none;">
                    <a class="download" href="javascript:document.forms.submit();">
                        Generar reporte de ventas
                    </a>
                    <form name="forms" target="_blank" method="post" action="http://localhost:8010/PHPP2U/pdf.php">
                    <input type='submit' value="Generar reporte de ventas" style=" text-decoration: none; 
                           padding: 0px; margin: 0px; border:0px; background-color: transparent;color: white;font-family: 'Poppins', sans-serif;display:none;">
                    <input type="text" value="<%= id_neg %>" name="id_neg" style="display:none;" id="report">
                    </form>
                </li>
                <li style="list-style:none;">
                    <a class="download" href="javascript:document.formcs.submit();">
                        Cerrar Sesión
                    </a>
                 <form action="LogOut" method="post" name="formcs"><input type="submit" value="Cerrar sesión" style="text-decoration: none; padding: 0px; margin: 0px; border:0px; background-color: transparent;display:none;"></form>
                </li>
            </ul></nav>

        <!-- Page Content Holder -->
        <div id="content">

            <nav class="navbar navbar-expand-lg navbar-light bg-light">
                <div class="container-fluid">

                    <button type="button" id="sidebarCollapse" class="navbar-btn">
                        <span></span>
                        <span></span>
                        <span></span>
                    </button>
                    <button class="btn btn-dark d-inline-block d-lg-none ml-auto" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <i class="fas fa-align-justify"></i>
                    </button>

                    <div style="margin-left: 30px;">
                    <h2>Inventario</h2>
                    </div>
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">

                    </div>
                </div>
            </nav>
            

            <div name="inventory" id="inventory">

            
            <section>
                
                <div class="line"></div>
                <h3>Agregar Producto</h3>

            <form action="CreateProduct" method="post">
                <input type="text" maxlength="40" placeholder="Nombre" name="Nom_pro" id="Nom_pro" class="reg_pro_input" style="width: 20%; min-width: 200px;" onkeypress="return validateL(event,this);">
                <input type="text" maxlength="11" placeholder="$ Venta" name="Pre_ven" id="Pre_ven" min="0" class="reg_pro_input" style="width: 8%; min-width: 85px;" onkeypress="return validatePoint(event,this);">
                <input type="text" maxlength="11" placeholder="$ Compra" name="Pre_com" id="Pre_com" min="0" class="reg_pro_input" style="width: 10%; width: 100px;" onkeypress="return validatePoint(event,this);">
                <input type="text" maxlength="11" placeholder="Cantidad" name="Can_ivt" id="Can_ivt" min="0" class="reg_pro_input" style="width: 9%; min-width: 100px;" onkeypress="return validateN(event,this);">
                <select name="Id_unm" id="Id_unm" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                    <option>Medida</option>
                    <%
                    java.sql.Connection con = Connection.getConnection();
                    java.sql.Statement set = con.createStatement();
                    java.sql.ResultSet rs = set.executeQuery("select * from cunidad_medida where id_neg="+id_neg);
                    while(rs.next()){
                    String um = new String(rs.getString("Nom_unm").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= um %></option>
                    <%
                    }
                    con.close();
                    %>
                </select>
                <textarea maxlength="40" name="Id_des" placeholder="Descripción" id="Id_des" class="reg_pro_input" style="width: 20%; min-width: 200px; height: 30px; max-height: 30px; min-height: 30px; margin: 0px; padding: 0px; transform: translateY(10px);"></textarea>
                <select name="Id_tpo" id="Id_tpo" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                    <option name="">Categoría</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from ctipo_producto where id_neg="+id_neg);
                    while(rs.next()){
                    String ct = new String(rs.getString("Nom_tpo").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= ct %></option>
                    <%
                    }
                    con.close();
                    %>
                </select>
                <input type="submit" value="Guardar" class="reg_pro_submit" style="width: 8%; min-width: 80px;" onclick="
                       return insertProduct();">
            </form>
            </section>
            <div class="line"></div>
            <!--**********Busqueda de productos********-->
            <h3>Productos Registrados</h3>
            <section >
                <input type="text" id="parameter" placeholder="Buscar..." onkeyup="getProducts();" style="float: left;" class="reg_pro_input"> <br><br>
            </section>
            Filtros:
            <select id="filterUM" onclick="getProducts();" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 25px;">
                <option>Seleccione</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from cunidad_medida where id_neg="+id_neg);
                    while(rs.next()){
                    String um = new String(rs.getString("Nom_unm").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= um %></option>
                    <%
                    }
                    con.close();
                    %>
            </select>
            <select id="filterCAT" onclick="getProducts();" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 25px;">
                <option>Seleccione</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from ctipo_producto where id_neg="+id_neg);
                    while(rs.next()){
                    String ct = new String(rs.getString("Nom_tpo").getBytes(),"UTF-8");
                    %>
                    <option><%= ct %></option>
                    <%
                    }
                    con.close();
                    %>
            </select>
            <br>
            <br>
            <div id="table" style="height:235px; overflow-y: auto; align-content: center;">
            </div>

            
            </div>
            

            <!--*************Modificar de productos*******************-->
        <div name="modifyInventory" id="modifyInventory">
            <div class="line"></div>
            <h3>Modificar </h3>
            <form action="UpdateProduct" method="post">
                <input type="text" placeholder="Nombre" name="oldNameProduct" id="oldNameProduct" readonly="readonly" style="text-decoration: none; border-color: transparent; border: 0px; margin:0px; padding: 0px; outline: none; display: none;">
                <input type="text" placeholder="Nombre" name="nameProduct" id="nameProduct" class="reg_pro_input" style="width: 20%; min-width: 200px;" onkeypress="return validateL(event,this);">
                <input type="text" placeholder="$Venta" name="priceVen" id="priceVen" class="reg_pro_input" style="width: 8%; min-width: 85px;" onkeypress="return validatePoint(event,this);">
                <input type="text" placeholder="$Compra" name="priceCom" id="priceCom" class="reg_pro_input" style="width: 10%; width: 100px;" onkeypress="return validatePoint(event,this);">
                <input type="text" placeholder="Cantidad" name="quantity" id="quantity" class="reg_pro_input" style="width: 9%; min-width: 100px;" onkeypress="return validateN(event,this);">
                <select name="uM" id="uM" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                    <option>Medida</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from cunidad_medida where id_neg="+id_neg);
                    while(rs.next()){
                    String um = new String(rs.getString("Nom_unm").getBytes(),"UTF-8");   
                    %>
                    <option name=""><%= um %></option>
                    <%
                    }
                    con.close();
                    %>
                </select>
                <textarea name="description" id="description" class="reg_pro_input" style="width: 20%; min-width: 200px; height: 30px; max-height: 30px; min-height: 30px; margin: 0px; padding: 0px; transform: translateY(10px);"></textarea>
                <select name="tPO" id="tPO" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                    <option name="">Categoría</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from ctipo_producto where id_neg="+id_neg);
                    while(rs.next()){
                    String tp = new String(rs.getString("Nom_tpo").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= tp %></option>
                    <%
                    }
                    con.close();
                    %>
                </select>
                <input type="submit" class="reg_pro_submit" value="Modificar" style="width: 8%; min-width: 80px;" onclick="return modifyProducttt();">
            </form>
        </div>
<!--**************************************************Crear de Medida******************************************************************-->               
        <div name="um" id="um">
                <div class="line"></div>
                <h3>Agregar Unidad de Medida</h3>
        <form action="CreateUnity" method="post">
            <input type="text" placeholder="Nombre de la UM" name="Nom_unm" class="reg_pro_input">
            <input type="submit" value="Crear Unidad" class="reg_pro_submit" style="width:130px;">
        </form>
<!--*************************************************Buscar de Medida******************************************************************-->              
                <div class="line"></div>
                <h3>Unidades de Medida</h3>
                <section>
                    <input type="text" id="parameterum" placeholder="Buscar..." onkeyup="um();" class="reg_pro_input" style="float: left;"> <br>
                </section>
                <br>
                <section id="tableum">
                </section>
        </div>

<!--************************************************Modificar de Medida****************************************************************-->
        <div name="modifyUM" id="modifyUM">
            <div class="line"></div>
            <h3>Modificar Unidad de Medida</h3>
        <form action="updateUnity" method="post">
            <input type="text" placeholder="Id" id="Id_UM" name="Id_UM" readonly="readonly" class="reg_pro_input">
            <input type="text" placeholder="Nuevo Nombre" id="Nom_UM" name="Nom_UM" class="reg_pro_input">
            <input type="submit" value="Modificar" class="reg_pro_submit">
        </form> 
        </div>
<!--************************************************Insertar Categorías****************************************************************-->
        
        <div name="cat" id="cat">
            <div class="line"></div>
            <h3>Agregar Categoria</h3>
        <form action="CreateType" method="post">
            <input type="text" placeholder="Nombre del Nuevo Tipo" name="Nom_tpo" class="reg_pro_input">
            <input type="submit" value="Crear Categoría" class="reg_pro_submit" style="width:145px;">
        </form>
<!--*****************************************Buscar de Categoria****************************************************-->
            <section>
                <div class="line"></div>
            <h3>Categorias</h3>
                <input type="text" id="parametercat" placeholder="Buscar..." onkeyup="cat();" class="reg_pro_input" style="float: left;"> <br>
            </section>
<br>
                <section id="tabletp">
                </section>
        </div>
<!--***********************************Modificar de Categoria****************************************************************-->
        <div name="modifyCAT" id="modifyCAT">
            <div class="line"></div>
            <h3>Modificar Categoria</h3>
        <form action="modifyCAT" method="post">
            <input type="text" placeholder="Id" name="Id_TPO" id="Id_TPO" readonly="readonly" class="reg_pro_input">
            <input type="text" placeholder="Nuevo Nombre" name="NTPO" id="NTPO" class="reg_pro_input">
            <input type="submit" value="Modificar Categoría" class="reg_pro_submit">
        </form>
        </div>
<!--*****************************************************Ventas*************************************************************************-->                
        <div name="sell" id="sell">
            <div class="line"></div>
            <h3>Productos Disponibles</h3>
            <section>
                <input type="text" id="parameterSell" placeholder="Buscar..." onkeyup="sp();" class="reg_pro_input" style="float: left;"> <br>
            </section>
            <br>
                <select id="filterUMS" onclick="sp();" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                <option>Seleccione</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from cunidad_medida where id_neg="+id_neg);
                    while(rs.next()){
                    String um = new String(rs.getString("Nom_unm").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= um %></option>
                    <%
                    }
                    con.close();
                    %>
            </select>
            <select id="filterCATS" onclick="sp();" class="reg_pro_input" style="width: 11%; min-width: 110px; height: 30px;">
                <option>Seleccione</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from ctipo_producto where id_neg="+id_neg);
                    while(rs.next()){
                    String ct = new String(rs.getString("Nom_tpo").getBytes(),"UTF-8");
                    %>
                    <option><%= ct %></option>
                    <%
                    }
                    con.close();
                    %>
            </select>
            <br>
            <br>
            <div id="tableSell" style="height:235px; overflow-y: auto; align-content: center;">
            </div>
            <div class="line"></div>
            <h3>Realizar Venta</h3>
            <style>
                th{
                   padding: 3px;
                }
            </style>
            <section>
                <table id="pS" class="table">
                    <thead><tr><th>Producto</th><th>Precio</th><th>Cantidad</th><th>Disponibles</th><th>Subtotal</th><th>Quitar</th></tr></thead>
                    <tbody></tbody>
                    <tfoot><tr><td>Total:</td><td>$<input type="number" id="totalS" style="border:0;" value="0" min="1" class="reg_pro_input"></td><td></td><td></td><td></td><td><input type="button" id="save" value="Guardar" disabled="true" onclick="saveSell()" class="reg_pro_submit"></td></tr></tfoot>
                </table>
            </section>   
        </div>
<!--***************************************************Gráficas***********************************************************************-->                
        <div id="graphics">
            <div class="line"></div>
            <h3>Ventas por producto</h3>
            <select id="psR" class="reg_pro_input">
                <option>Seleccione</option>
                    <%
                    con = Connection.getConnection();
                    set = con.createStatement();
                    rs = set.executeQuery("select * from mproducto where id_neg="+id_neg);
                    while(rs.next()){
                    String name = new String(rs.getString("Nom_pro").getBytes(),"UTF-8");
                    %>
                    <option name=""><%= name %></option>
                    <%
                    }
                    con.close();
                    %>
            </select>
            &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
            <select id="days" class="reg_pro_input">
                <option>Últimos 7 días</option>
                <option>Últimos 15 días</option>
                <option>Últimos 30 días</option>
            </select>
            &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
            <input type="button" value="Graficar" onclick="graph();" class="reg_pro_submit">
            <div id="bestSellers">
            </div>
        </div>
<!--***************************************************Ventas por día*****************************************************************-->                
        <div id="bestSells">
            <h3>Ganancias por dia</h3>
            <select id="dayso" class="reg_pro_input">
                <option>Últimos 7 días</option>
                <option>Últimos 15 días</option>
                <option>Últimos 30 días</option>
            </select>
            &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
            <input type="button" value="Graficar" onclick="graph2();" class="reg_pro_submit">
            <div id="BSG" style="width: 100%;">
            </div>
        </div>
<!--***************************************************Top de productos***************************************************************-->                
        <div id="bestProducts">
            <h3>Productos mas vendidos</h3>
            <select id="daysoo" class="reg_pro_input">
                <option>Últimos 7 días</option>
                <option>Últimos 15 días</option>
                <option>Últimos 30 días</option>
            </select>
            &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
            <input type="button" value="Ver productos" onclick="tableTopP();" class="reg_pro_submit" style="width:150px;">
            <div id="BPP">
            </div>
        </div>

            <!--Fin Content-->
        </div>
        <!--Fin wrapper-->
    </div>
    
    <!-- Popper.JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.0/umd/popper.min.js" integrity="sha384-cs/chFZiN24E4KMATLdqdvsezGxaGsi4hLGOzlXwp5UZB1LY//20VyM2taTB4QvJ" crossorigin="anonymous"></script>
    <!-- Bootstrap JS -->
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.0/js/bootstrap.min.js" integrity="sha384-uefMccjFJAIv6A+rW+L4AHf99KvxDjWSu1z9VI8SKNVmz4sk7buKt/6v9KI65qnm" crossorigin="anonymous"></script>

    <script type="text/javascript">
        $(document).ready(function () {
            $('#sidebarCollapse').on('click', function () {
                $('#sidebar').toggleClass('active');
                $(this).toggleClass('active');
            });
        });
    </script>
</body>
</html>