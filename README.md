# CSC584 Individual Assignment 2: Student Profile Management System

A Java web application built for CSC584 using Java Servlets, JavaBeans, JSP, JSTL, JDBC, Apache Derby, and GlassFish Server to manage student profiles with full create, read, search, filter, update, and delete functionality.

## Project Description

This project is developed for CSC584 Individual Assignment 2.

The application allows students to add new profiles, view saved profiles, search by keywords (student ID, name, and hobbies), filter by hobbies, update existing records, and delete profiles with browser confirmation.

## Technologies Used
* HTML5
* CSS3
* Java SE / Java EE
* JavaBean 
* Java Servlet 
* JavaServer Pages 
* JSTL 
* JDBC with Apache Derby 
* NetBeans IDE and GlassFish Server

## Features
* Add new student profiles via index.html and ProfileServlet with display on profile.jsp.
* View all profiles on viewProfiles.jsp, search by keyword across ID, name, and hobbies, and filter using dropdown based on hobbies stored in the database.
* Update existing student records after selecting a student ID using JSTL and SQL tags.
* Delete profiles with browser confirmation before executing deletion.
* Warm beige and coffee card styling using clean system sans-serif typography.

## Database Setup
1. Start the Apache Derby Network Server on port 1527.
2. Connect to jdbc:derby://localhost:1527/StudentProfilesDB using username app and password app.
3. Run the statements in database.sql to create the APP.PROFILE table and insert sample student records.

## How to Run
1. Open the project folder in NetBeans IDE.
2. Start Apache Derby Network Server and ensure GlassFish Server is configured and running.
3. Run database.sql to set up StudentProfilesDB and APP.PROFILE.
4. Right-click the project and select Clean and Build, then select Run.

## Student Information
* Name: AQIL ISAAC BIN ABDUL RAZAK
* Class: CDCS2404A
* Course: CSC584
