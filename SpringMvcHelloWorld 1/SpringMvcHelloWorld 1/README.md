# Elegant Interior Design Platform

A secure and modern Spring MVC web application for managing interior design service bookings.

## 🎨 Overview
This platform allows clients to register, browse design styles, and book consultations by uploading reference images and project details. It features a premium UI and a robust Spring-based backend.

## 🚀 Key Features
- **User Authentication**: Secure Login/Register flow with Session management.
- **Booking System**: Submit project details and upload reference images (JPG/PNG).
- **Premium UI**: Modern Glassmorphism design using Bootstrap 5 and Google Fonts.
- **Cross-DB Compatibility**: Database queries are optimized for H2, MySQL, and PostgreSQL.
- **Automated Schema**: Tables are automatically created/updated on startup.

## 📂 Project Structure
```text
src/main/java/com/example/
├── controller/        # Auth, Booking, and User flows
├── dao/               # JDBC Database Access Objects
├── dto/               # Data Transfer Objects (User, Booking)
├── security/          # JWT and Session Interceptors
└── service/           # Business Logic (File handling)

src/main/webapp/
├── WEB-INF/views/     # JSP pages
├── css/               # Global styles (style.css)
└── uploads/           # User-uploaded design references
```

## 🛠️ Tech Stack
- **Spring Framework 6** (MVC, JDBC)
- **H2 Database** (File-persistent)
- **Jakarta Servlet API**
- **JSP + JSTL + Bootstrap 5**
- **Maven** (Build Tool)

## ⚙️ How to Run
1.  **Build**: Run `mvn clean package` or `./deploy.bat`.
2.  **Deploy**: Deploy `target/SpringMvcHelloWorld.war` to Tomcat 10.1+.
3.  **Database**: The H2 database file is stored at `C:/Users/Dell/data/employeedb`. Delete this file if you need to reset the schema.
4.  **Access**: Visit `http://localhost:8080/SpringMvcHelloWorld/index`

## 👤 Credits
Developed as part of the Web Programming II Course.
