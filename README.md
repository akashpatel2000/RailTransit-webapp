
---

# Online Railway Booking System

## Overview

This project implements a web-based railway booking system using **HTML/JSP** for the front-end, **Java** for application logic, and **MySQL** as the database. The system allows customers to search train schedules, make reservations, and manage accounts. Customer representatives and managers have additional administrative functionalities.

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

The MySQL database stores the following main entities:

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
* Backend: Java, JDBC
* Database: MySQL hosted on **AWS**
* The system is deployed on a web server accessible via URL

## Usage - The urls and instances will not be valid due to temporary server hosting. Run the project in local tomcat server and create new local DB from the schema in the project.

1. Access the web application using the provided URL - 
2. Log in as a **customer**, **customer representative**, or **manager/admin**
3. Perform tasks according to your role

---

