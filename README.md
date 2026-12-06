# Paper4U

A web system for stationery shops, built in 2019 by the **HyperSoft Code** team at CECyT 9 "Juan de Dios Bátiz" (IPN, Mexico).

Shop owners manage inventory, record sales and handle users. The most interesting part is the simulator: you pick a spot on the map of the Magdalena Contreras borough in Mexico City, and the system weighs it against nearby schools to help you decide whether it's worth opening a stationery shop there. Administrators define the zones and see usage charts.

## Structure

```
src/java/Controller/  database connection, validation, email and inventory logic
src/java/Model/       servlets (products, users, sales…)
web/                  JSP pages, styles, scripts and libraries (web/jar)
database/Hyper.sql    database schema
```

## Running

1. Open the folder as a web project in NetBeans (Java 8 + Apache Tomcat).
2. Create the database with `database/Hyper.sql`.
3. Set `DB_USER`, `DB_PASSWORD` and `MAIL_PASS` as environment variables.
4. Put your Google Maps key in `web/adminZones.jsp` and `web/simulator.jsp` (`TU_GOOGLE_MAPS_KEY`).

## Tech stack

Java, JSP, Servlets, MySQL, JavaMail, Google Maps JavaScript API, Morris.js

> School project from 2019. The code is kept as it was delivered; only credentials and generated files were removed.
