# Online Railway Booking System

## Overview

This project implements a web-based railway booking system using **HTML/JSP** for the front-end, **Java** for application logic, and an embedded **H2** database (MySQL also works). The system allows customers to search train schedules, make reservations, and manage accounts. Customer representatives and managers have additional administrative functionalities.

## Features

### Customer

* Browse/search train schedules by origin, destination, and date
* Make **one-way** or **round-trip** reservations
* Cancel reservations
* View reservation history and travel itinerary
* Submit questions to customer service

### Customer Representative

* Edit and delete train schedules
* Respond to customer inquiries
* View customers with reservations on a given transit line or date
* List train schedules for a specific station

### Manager/Admin

* Add, edit, delete customer representatives
* Generate monthly sales reports
* Produce reservation lists by transit line or customer
* View total revenue by transit line or customer
* Identify top-performing customers and busiest transit lines

## System Users

* **Customers** – make reservations and browse schedules
* **Customer Representatives** – manage schedules and assist customers
* **Manager/Admin** – oversee system, generate reports, manage representatives

## Database

The database stores the following main entities:

* **Trains** – unique train ID
* **Stations** – unique station ID, name, city, state
* **Train Schedules** – transit line, stops, departure/arrival times, fares
* **Reservations** – reservation ID, passenger, date, total fare
* **Customers** – username, password, personal info
* **Employees** – username, password, personal info

## Access Control

* **Customers** cannot access other customers’ or employee information
* **Customer Representatives** cannot perform manager-level tasks
* **Managers/Admins** have full system access

## Implementation

* Front-end: HTML/JSP
* Backend: Java 21, JDBC, Maven, embedded Jetty
* Database: H2 in memory, created and filled with sample data at start

## Run it

Only Java 21 is needed.

```
mvnw.cmd jetty:run        (Windows)
sh mvnw jetty:run         (Mac/Linux)
```

Then open http://localhost:8080 and log in:

| Role | Username | Password |
|---|---|---|
| Customer | user5 | pass5 |
| Customer representative | empuser | emppass |
| Admin | adminuser | adminpass |

The sample trains run on 04/20/2020, for example from East Orange to Hackettstown.

To use MySQL instead, load `src/main/resources/schema-mysql.sql` and set `RAIL_DB_URL`, `RAIL_DB_USER` and `RAIL_DB_PASSWORD`.

## Screenshots

![Home page](docs/home.png)
![Ticket reservation](docs/customer-reserve.png)
![Train schedule for employees](docs/employee-schedule.png)
![Admin menu](docs/admin-home.png)

## Limits

This is coursework. Passwords are stored in plain text and several SQL queries are built from strings, so do not put it on the internet.
