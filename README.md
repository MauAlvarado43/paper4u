# Paper4U

Sistema web para papelerías, hecho en 2019 por el equipo **HyperSoft Code** en el CECyT 9 "Juan de Dios Bátiz" (IPN).

Los dueños llevan el inventario, registran ventas y administran usuarios. Lo más interesante es el simulador: eliges un punto en el mapa de la alcaldía Magdalena Contreras y el sistema lo compara con las escuelas cercanas para ayudarte a decidir si conviene abrir una papelería ahí. Los administradores definen las zonas y ven gráficas del uso.

## Estructura

```
src/java/Controller/  conexión, validaciones, correo y lógica de inventario
src/java/Model/       servlets (alta de productos, usuarios, ventas…)
web/                  páginas JSP, estilos, scripts y librerías (web/jar)
database/Hyper.sql    esquema de la base de datos
```

## Correr

1. Abre la carpeta como proyecto web en NetBeans (Java 8 + Apache Tomcat).
2. Crea la base con `database/Hyper.sql`.
3. Define `DB_USER`, `DB_PASSWORD` y `MAIL_PASS` como variables de entorno.
4. Pon tu llave de Google Maps en `web/adminZones.jsp` y `web/simulator.jsp` (`TU_GOOGLE_MAPS_KEY`).

## Tecnologías

Java, JSP, Servlets, MySQL, JavaMail, Google Maps JavaScript API, Morris.js

> Proyecto escolar de 2019. El código se conserva tal como se entregó, solo se quitaron credenciales y archivos generados.
