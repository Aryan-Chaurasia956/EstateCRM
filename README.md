<h1 align="center">🏢 Estate Building Management System</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Java-8%2B-ED8B00?style=for-the-badge&logo=java&logoColor=white" alt="Java">
  <img src="https://img.shields.io/badge/Spring_Boot-Framework-6DB33F?style=for-the-badge&logo=spring-boot&logoColor=white" alt="Spring Boot">
  <img src="https://img.shields.io/badge/Spring_Security-Auth-6DB33F?style=for-the-badge&logo=spring-security&logoColor=white" alt="Spring Security">
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/Bootstrap-UI_Library-563D7C?style=for-the-badge&logo=bootstrap&logoColor=white" alt="Bootstrap">
</p>

<p align="center">
  <i>A comprehensive, full-stack real estate management platform designed to streamline agency operations, property tracking, and customer relations.</i>
</p>

---

## 📝 Overview

**EstateBuilding** is an enterprise-level web application built to solve the core challenges of real estate management. Developed using **Spring Boot**, the system provides a robust platform for administrators and staff to manage properties, track customer interactions, and assign tasks, while offering a public-facing portal for prospective clients.

This project was built from the ground up to demonstrate a solid understanding of modern backend development, relational database design, secure web environments, and clean code practices.

## ✨ Key Features

### 🛡️ Security & Authorization
* **Role-Based Access Control (RBAC):** Implemented using Spring Security to strictly separate permissions between `ADMIN` (full access) and `STAFF` (limited to assigned tasks).
* **Secure Authentication:** Password encryption and secure session management.

### 🏢 Property (Building) Management
* **Advanced Dynamic Search:** A powerful search engine allowing users to filter properties based on complex criteria (location, floor area, rent price ranges, assigned staff, and building types).
* **CRUD Operations:** Complete lifecycle management for building records, including detailed attributes and rental areas.

### 👥 Customer & Staff Management
* **Customer Tracking:** Record customer details, track interaction history, and update transaction statuses.
* **Task Delegation:** Administrators can assign specific buildings and customers to individual staff members for targeted follow-up.

### 💻 Responsive UI
* **Admin Dashboard:** Integrated with the **Ace Admin Template** for a professional, data-rich management interface.
* **Public Web Portal:** A user-friendly interface for clients to browse properties and read agency news.

---

## 🛠️ Tech Stack & Architecture

### 🧠 Technical Highlights
* **Architecture:** Strictly adheres to the **3-Layer MVC Architecture** (Controller, Service, Repository) ensuring clean separation of concerns and maintainability.
* **Database Querying:** Utilized a hybrid approach of **Spring Data JPA** for standard ORM operations and **Custom JDBC** to troubleshoot and optimize complex dynamic SQL queries involving multi-table joins (especially for the advanced search engine).
* **Design Patterns:** Applied software design patterns, including the **Builder Pattern**, to handle flexible and complex object creation across the application.

### Backend
* **Language:** Java
* **Framework:** Spring Boot, Spring MVC
* **Security:** Spring Security
* **Persistence:** Spring Data JPA, Hibernate, JDBC
* **Data Mapping:** ModelMapper

### Frontend
* **Templating:** JSP (JavaServer Pages)
* **Layout Management:** SiteMesh (Decorators)
* **Libraries:** Bootstrap, jQuery, SweetAlert2, FontAwesome

### Database & Tools
* **Database:** MySQL
* **Build Tool:** Maven
* **Version Control:** Git

---

## 📂 Project Structure

```text
EstateBuilding/
├── src/main/java/com/javaweb/
│   ├── api/            # REST APIs handling AJAX requests
│   ├── config/         # Spring Boot, Security, and JPA Configurations
│   ├── controller/     # MVC Controllers handling view routing
│   ├── converter/      # Data transformation between DTOs and Entities
│   ├── entity/         # Hibernate/JPA Entities mapping to DB tables
│   ├── model/          # DTOs, Search Requests, and API Responses
│   ├── repository/     # Spring Data Repositories & Custom JDBC implementations
│   ├── security/       # Custom UserDetailsService and Authentication handlers
│   └── service/        # Core business logic implementation
├── src/main/resources/
│   ├── static/         # CSS, JS, Images, and Vendor libraries (Ace Admin)
│   └── application.properties # Environment and DB configurations
└── src/main/webapp/
    ├── WEB-INF/
    │   ├── decorators/ # SiteMesh layout decorators
    │   └── views/      # JSP pages divided into /admin and /web
    └── decorators.xml  # SiteMesh mapping rules
```

---

## 🚀 Setup & Installation

You can use the website I have already deployed, or clone it to your machine to run locally.
### If you wish to use the existing website, here are three types of accounts you can use to log in:

1. Usename: admin

   Password: 123456

2. Usename: nguoidung

   Password: 123456

3. Usename: nhanvien

   Password: 123456

### Prerequisites
* **JDK:** 8 or higher
* **Maven:** 3.x
* **Database:** MySQL Server 8.0+

### Installation Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/BrambleClaw123/EstateBuilding.git
   cd EstateBuilding
   ```

2. **Configure the Database:**
   * Create a new MySQL database named `estatebuilding`.
   * Open `src/main/resources/application.properties` and update your database credentials:
     ```properties
     spring.datasource.url=jdbc:mysql://localhost:3306/estatebuilding
     spring.datasource.username=root
     spring.datasource.password=your_password
     ```

3. **Build the Application:**
   ```bash
   mvn clean install
   ```

4. **Run the Application:**
   ```bash
   mvn spring-boot:run
   ```

5. **Access the System:**
   * **Public Portal:** `http://localhost:8080/`
   * **Admin Dashboard:** `http://localhost:8080/admin/home`

---

## 📸 Screenshots

<details>
  <summary>Click to view screenshots</summary>

  ### Admin Dashboard
  ![Admin Dashboard](https://github.com/user-attachments/assets/ced571c3-6984-4166-90d7-4f786b0c4587)


  ### Dynamic Building Search
  ![Search Feature](https://github.com/user-attachments/assets/95cdbe74-36aa-4f3d-8371-7e03621d3407)


  ### Staff Assignment Modal
  ![Staff Assignment](https://github.com/user-attachments/assets/2f6dc3c0-c718-480a-961d-9efd3f52e461)


</details>

---

## 👤 Author
**Huynh Pham Hoang Kha**
* **GitHub:** [@BrambleClaw](https://github.com/BrambleClaw123)
* **Email:** khahoang334455@gmail.com

> *If you found this project interesting or helpful, feel free to leave a ⭐!*
