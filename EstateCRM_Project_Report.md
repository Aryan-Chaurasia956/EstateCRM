# EstateCRM – Real Estate Management System

A Report Submitted in  
Partial Fulfilment for  
award of Bachelor of Technology  
In  
**ADVANCED JAVA PROGRAMMING (BCSEH0556)**  
CSER Vth Semester  

By  
**Aniket Soni** (2401331690005)  
**Aryan Chaurasia** (2401331690012)  
**Anuj Sharma** (2401331690008)  

Under the Supervision of  
**MS. ADITEE MATTOO**  
Assistant Professor  
Department of Computer Science & Engineering  
School of Computer Science and Information Technology  
**NOIDA INSTITUTE OF ENGINEERING AND TECHNOLOGY**  
**GREATER NOIDA**  
(An Autonomous Institute)  
Affiliated to  
DR. A.P.J. ABDUL KALAM TECHNICAL UNIVERSITY, LUCKNOW  
Session 2026-27-ODD  
November-2026  

---

## DECLARATION

We hereby declare that the work presented in this report was carried out by us. We have not submitted the matter embodied in this report for the award of any degree or diploma of any other University or Institute.

**Team Leader:**  
Aniket Soni (Roll No.: 2401331690005)  
______________________  

**Team Members:**  
1.) Aryan Chaurasia (Roll No.: 2401331690012)  
_______________________  
2.) Anuj Sharma (Roll No.: 2401331690008)  
_______________________  

---

## CERTIFICATE

Certified that Aniket Soni (2401331690005), Aryan Chaurasia (2401331690012) and Anuj Sharma (2401331690008) have carried out the project work presented in this Project Report in partial fulfillment of the requirements for the award of Bachelor of Technology in Computer Science and Engineering from Noida Institute of Engineering & Technology under my supervision.

Signature: ____________  
Ms. Aditee Mattoo  
Assistant Professor  
Department of Computer Science & Engineering  
NIET, Greater Noida  

Signature: ____________  
Dr. Tripti Sharma  
Head of Department  
Department of Computer Science & Engineering  
NIET, Greater Noida  

---

## ACKNOWLEDGEMENT

We would like to express our heartfelt gratitude to **Ms. Aditee Mattoo**, Assistant Professor, Department of Computer Science & Engineering, for her invaluable guidance, support, and continuous supervision throughout the development of this project. Her expertise and encouragement have been pivotal in shaping the project.

We would also like to extend our thanks and appreciation to our esteemed HOD (**Dr. Tripti Sharma**), Head of Department, Department of Computer Science & Engineering, for her continuous motivation and support. Her encouragement has been instrumental in completing this project successfully.

Finally, we are deeply thankful to our teammates, friends, and everyone who directly or indirectly contributed to this project with their knowledge, advice, and assistance.

---

## ABSTRACT

EstateCRM is a web-based real estate and property management platform designed to streamline property tracking, customer relationship management, and staff task delegation for real estate agencies. Built using Java, Spring Boot, Spring Security, Spring Data JPA, JSP, SiteMesh, and MySQL, the system provides a centralized environment that connects public property inquiries with internal administrative operations.

The platform facilitates collaboration among administrators, managers, staff members, and prospective clients through role-based access control and a structured 3-layer MVC architecture. Prospective clients can browse featured properties, read agency news, register accounts, and submit contact inquiries through the public web portal. Administrators can add, update, search, and delete building listings, manage rental areas, record and update customer demands, delegate buildings and customers to specific staff members, and manage user accounts and roles. Staff members can view and follow up on the properties and customers assigned to them.

The system incorporates dynamic multi-criteria building search using native SQL queries, JPQL-based customer filtering, JPA auditing for tracking record creation and modification metadata, and BCrypt password encryption for secure authentication.

The primary objective of the project is to replace fragmented, manual real estate tracking with a unified digital CRM workflow that improves operational transparency, response speed, and record accuracy.

---

## TABLE OF CONTENTS

| Section | Title | Page No. |
|---|---|---|
| | Declaration | i |
| | Certificate | ii |
| | Acknowledgement | iii |
| | Abstract | iv |
| **CHAPTER 1: INTRODUCTION** | | **3-5** |
| | 1.1 Overview | 3 |
| | 1.2 Objective And Scope | 4-5 |
| **CHAPTER 2: LITERATURE REVIEW** | | **5-7** |
| | 2.1 Overview of Existing Systems | 5-6 |
| | 2.2 Limitations of Existing Systems | 6-7 |
| **CHAPTER 3: REQUIREMENTS** | | **8-10** |
| | 3.1 Functional Requirements | 8-9 |
| | 3.2 Non-Functional Requirements | 9 |
| | 3.3 Software and Hardware Requirements | 9-10 |
| **CHAPTER 4: SYSTEM DESIGN AND IMPLEMENTATION** | | **11-15** |
| | 4.1 System Architecture (Flow diagram) | 11 |
| | 4.2 GUI Design | 12 |
| | 4.3 Database Design | 13 |
| | 4.4 Implementation Details | 14-15 |
| **CHAPTER 5: TESTING AND RESULTS** | | **16-17** |
| | 5.1 Testing Methodology | 16 |
| | 5.2 Test Cases and Results | 17 |
| **CHAPTER 6: CONCLUSION AND FUTURE WORK** | | **18-19** |
| | 6.1 Conclusion | 18 |
| | 6.2 Future Work | 19 |
| **APPENDIX** | | **20-23** |

---

## LIST OF TABLES

| Table no. | Table Caption | Page no. |
|---|---|---|
| 3.3.1 | Software Requirements for EstateCRM | 9 |
| 3.3.2 | Hardware Requirements for EstateCRM | 10 |
| 5.2 | Test Results of EstateCRM | 17 |

---

## List Of Figures

| Figure no. | Figure Caption | Page no. |
|---|---|---|
| 4.1 | System Architecture of EstateCRM | 11 |
| 4.2.1 | Public Home Page of EstateCRM | 12 |
| 4.2.2 | Admin Building List and Search Page | 12 |
| 4.3 | Entity Relationship (ER) Diagram of EstateCRM | 13 |
| 7.1 | Application Entry Point and Security Configuration | 20 |
| 7.2.1 | Source Code for User Authentication and Account Management | 21 |
| 7.2.2 | Source Code for Building REST API and Dynamic Search | 22 |
| 7.2.3 | Source Code for Customer Management and Assignment | 23 |

---

# CHAPTER 1
# INTRODUCTION

Real estate agency operations involve continuous coordination across property inventories, client inquiries, site visits, rental area availability, and staff follow-ups. Managing large portfolios of commercial and residential buildings alongside prospective customer requirements through manual registers, spreadsheets, and scattered phone logs leads to missed inquiries, inconsistent property pricing, and poor visibility into staff workload.

EstateCRM is a full-stack web application developed using Spring Boot and Java Server Pages (JSP) to provide a centralized platform for real estate property and customer management. It combines an external public portal for clients with an authenticated administrative dashboard for agency administrators, managers, and staff.

Through the public portal, visitors can view property listings, explore company information and real estate news, register for an account, and submit contact inquiries that are stored directly in the agency database. Inside the administrative portal, authorized personnel can perform full CRUD operations on buildings and rental areas, execute multi-parameter building searches, manage customer profiles and service demands, assign specific properties and leads to staff members, and administer user accounts with role-based permissions.

By unifying property inventory, customer tracking, and staff delegation in a single database-backed application, EstateCRM improves agency productivity, accountability, and customer response times.

### 1.1 Overview

EstateCRM is a web-based real estate customer relationship and property management application developed in Java using the Spring Boot framework.

The system provides two integrated interfaces:
- **Public Web Portal:** Allows prospective clients to browse property showcases, filter by city/district and property type, read real estate news, register/sign in, and submit inquiries via an online contact form.
- **Admin Management Dashboard:** Allows administrators, managers, and staff to manage properties, customers, staff assignments, and user accounts.

The application follows a 3-layer MVC architecture (Controller / REST API, Service, and Repository) backed by MySQL. Role-based access control using Spring Security ensures that administrative routes (`/admin/**`) are restricted to authorized `ADMIN`, `MANAGER`, and `STAFF` roles, while sensitive operations such as building deletion and staff assignment are restricted to `ADMIN`.

### 1.2 Objective and Scope

#### Objective:
The main objective of EstateCRM is to simplify, centralize, and digitize real estate property and customer management operations.
- To provide a centralized web platform for managing building listings and customer inquiries.
- To enable dynamic multi-criteria searching across building attributes such as location, floor area, rental area range, rent price range, building type, and assigned staff.
- To support complete CRUD operations for properties, including multiple rental area units per building.
- To capture public contact inquiries directly into the customer database.
- To enable administrators to assign specific buildings and customers to individual staff members.
- To track customer interaction demands and statuses over time.
- To secure system access using role-based authentication and BCrypt-encrypted passwords.
- To automatically record creation and modification timestamps and authors via JPA Auditing.

#### Scope:
The scope of EstateCRM covers the end-to-end management of property listings, customer leads, staff assignments, and user accounts:
- **Public Portal:** Home page, About page, Properties listing page, News page, Contact inquiry submission, User Sign-Up, and Login.
- **Building Management:** Add, edit, view, search, and delete buildings along with associated rental areas (`rentarea`) and building types (`Ground Floor`, `Whole Building`, `Furnished`).
- **Customer Management:** Add, edit, search, soft-delete, and update service demands for customers, as well as capture leads from the public contact form.
- **Staff Assignment:** Assign multiple staff members to buildings (`assignmentbuilding`) and customers (`assignmentcustomer`) via interactive modals.
- **Account & Role Management:** Create, update, search, paginate, and soft-delete user accounts, reset passwords, update user profiles, and change passwords.

---

# CHAPTER 2
# LITERATURE REVIEW

The literature review examines existing real estate listing portals and Customer Relationship Management (CRM) systems designed for property agencies.

Digital real estate platforms typically separate into two categories: public property listing portals that focus on showcasing properties to buyers and tenants, and internal CRM tools used by sales teams to track leads and follow-ups. Research and industry practices in enterprise Java web development highlight that integrating both public lead capture and internal inventory/staff management within a unified 3-layer MVC architecture eliminates data silos and reduces manual data re-entry.

Hybrid persistence strategies—combining Spring Data JPA for standard CRUD and ORM relationships with custom dynamic SQL/JPQL queries for complex multi-table filtering—are widely recognized as effective for search-heavy real estate systems.

EstateCRM applies these principles by integrating a JSP/SiteMesh public portal with a Spring Boot / Spring Security administrative CRM backed by a normalized MySQL relational schema.

### 2.1 Overview of Existing Systems

In traditional real estate agencies, property and client management is commonly handled through standalone spreadsheets, paper files, phone logs, and generic messaging apps.

For example, property details and available rental areas are often maintained in separate Excel sheets, while customer inquiries received through phone calls or email are manually noted down and forwarded to sales agents. Tracking which agent is responsible for a particular building or client requires manual cross-checking, and updating property availability across records is slow and error-prone.

EstateCRM addresses these challenges by combining a public inquiry portal with an internal property and customer management system connected to a shared MySQL database.

### 2.2 Limitations of Existing Systems

- **Manual Record Keeping:** Property specs, rental units, and client inquiries are maintained manually in spreadsheets or notebooks.
- **Scattered Data:** Building inventories, customer demands, and staff assignments exist across disconnected files and emails.
- **Slow Multi-Criteria Search:** Filtering properties by combinations of area range, price range, district, building type, and assigned staff is tedious in spreadsheets.
- **Unclear Staff Accountability:** Tracking which staff member is assigned to each building or customer is difficult without structured assignment tables.
- **Lead Loss:** Public inquiries sent via email or phone are easily missed or delayed without direct database capture.
- **No Role-Based Access Control:** Shared spreadsheets expose all agency records to everyone without separating `ADMIN`, `MANAGER`, `STAFF`, and `USER` permissions.
- **Lack of Audit Metadata:** Manual files do not reliably record who created or last modified a customer or building record and when.

---

# CHAPTER 3
# REQUIREMENTS

### 3.1 Functional Requirements

The functional requirements define the core operations supported by EstateCRM:
- **User Authentication & Registration:** Users can register on `/sign-up` (assigned the `USER` role with BCrypt password hashing) and log in on `/login`, with role-based redirection (`/admin/home` for `ADMIN`/`MANAGER`/`STAFF`, `/trang-chu` for `USER`).
- **Role-Based Authorization:** Restricts `/admin/**` endpoints to `ADMIN`, `MANAGER`, and `STAFF` roles, and limits administrative actions (such as building/customer deletion and staff assignment) to `ADMIN`.
- **Building Management:** Admins can add, edit, and delete buildings, including multiple comma-separated rental areas, fees, manager details, district, and building types.
- **Dynamic Building Search:** Users in the admin panel can search buildings using any combination of name, floor area, district, locality, street, basements, direction, level, rental area range, rent price range, manager info, staff ID, and building types.
- **Building-to-Staff Assignment:** Admins can view available staff and assign/unassign staff members to any building via a modal backed by REST APIs.
- **Customer Management:** Admins and staff can search customers (by name, phone, email, or assigned staff), create new customers, edit customer details, update transactional demand notes, and soft-delete customer records (`is_active = 0`).
- **Customer-to-Staff Assignment:** Admins can assign staff members to handle specific customers.
- **Public Contact Inquiry:** Visitors can submit their name, email, phone number, and demand via `/lien-he` (`POST /api/contact`), which validates and persists the lead into the `customer` table.
- **User & Profile Management:** Admins can search/paginate users, create/update accounts, assign roles, reset passwords to default, and soft-delete users (`status = 0`); logged-in users can update their profile and change their password.
- **Startup Initialization:** On startup against a fresh database, `DataInitializer` seeds the `ADMIN`, `MANAGER`, `STAFF`, and `USER` roles and a default `admin` account if none exist.

### 3.2 Non-Functional Requirements

- **Security:** Passwords are encrypted using `BCryptPasswordEncoder`; administrative routes are protected via Spring Security filter chains; SQL parameters are bound cleanly in repository queries where applicable.
- **Performance:** Database connections are pooled using HikariCP, and multi-table building searches execute in a single filtered SQL query.
- **Reliability & Data Integrity:** Transactional service methods (`@Transactional`) and foreign-key constraints maintain consistency across `building`/`rentarea` and `user`/`role` relationships; soft deletes preserve historical customer and user records.
- **Usability:** Responsive Bootstrap layouts for both the public portal and the Ace Admin dashboard, with AJAX-powered modals and confirmation dialogs (SweetAlert2 / confirm prompts).
- **Maintainability:** Strict 3-layer separation (Controller/API, Service, Repository) with DTO-to-Entity conversion via ModelMapper and shared page layouts via SiteMesh decorators.
- **Auditability:** `JpaAuditingConfig` with `BaseEntity` automatically populates `createddate`, `createdby`, `modifieddate`, and `modifiedby` on entity persistence and updates.
- **Compatibility:** Accessible on modern desktop and mobile web browsers (Google Chrome, Microsoft Edge).

### 3.3 Software and Hardware Requirements

#### Software Requirements

The software requirements specify the applications and tools needed to develop and run EstateCRM.

| Software | Requirement |
|---|---|
| Operating System | Windows 10/11 or Linux |
| Programming Language | Java 8 (JDK 1.8) |
| Backend Framework | Spring Boot 2.0.9.RELEASE (Spring MVC, Spring Security, Spring Data JPA) |
| Frontend | JSP, JSTL, SiteMesh, HTML, CSS, Bootstrap, jQuery, AJAX |
| Database | MySQL Server 8.0+ |
| Embedded Server | Apache Tomcat 8.5.39 (with Tomcat Embed Jasper) |
| IDE | IntelliJ IDEA / Eclipse |
| Web Browser | Google Chrome / Microsoft Edge |
| Build Tool | Apache Maven 3.x |

*Table 3.3.1: Software Requirements for EstateCRM*

#### Hardware Requirements

The hardware requirements specify the minimum system resources needed to develop and use the application.

| Hardware | Minimum Requirement |
|---|---|
| Processor | Intel Core i3 or equivalent |
| RAM | 4 GB (8 GB recommended) |
| Hard Disk | 10 GB free storage |
| Display | 1366 × 768 resolution |
| Network | Local/Internet connection for MySQL & browser access |
| Input Devices | Keyboard and mouse |

*Table 3.3.2: Hardware Requirements for EstateCRM*

---

# CHAPTER 4
# SYSTEM DESIGN AND IMPLEMENTATION

### 4.1 System Architecture

EstateCRM follows a 3-layer MVC architecture built on Spring Boot, separating presentation, request routing, business logic, and data persistence:

```text
+-------------------------------------------------------------------+
|                        Users / Clients                            |
|       Public Visitors | Registered Users | Staff | Admin          |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                      Presentation Layer                           |
|   JSP Views (Public Portal & Ace Admin) + SiteMesh + Bootstrap    |
|                   jQuery / AJAX REST Calls                        |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|              Application / Controller & API Layer                 |
|  Spring Security Filter Chain (WebSecurityConfig)                 |
|  MVC Controllers: HomeController, BuildingController,             |
|                   CustomerController, UserController              |
|  REST APIs: BuildingAPI, CustomerAPI, UserAPI, ContactAPI         |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                      Business Logic Layer                         |
|  BuildingServiceImpl, CustomerServiceImpl, UserService,           |
|  RoleService, CustomUserDetailService, ModelMapper Converters     |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                 Data Access & Storage Layer                       |
|  Spring Data JPA Repositories + Custom JDBC/Native SQL/JPQL Impls |
|  JPA Auditing (JpaAuditingConfig)                                 |
|  MySQL Database (estatecrm) via HikariCP                          |
+-------------------------------------------------------------------+
```

*Figure 4.1: System Architecture of EstateCRM*

1. **Presentation Layer:** Renders JSP views wrapped by SiteMesh decorators (`web.jsp`, `admin.jsp`, `login.jsp`) and sends asynchronous JSON requests via jQuery AJAX for CRUD, assignment, and contact actions.
2. **Controller & Security Layer:** Spring Security authenticates users and enforces role permissions. MVC `@Controller` classes serve views with model attributes, while `@RestController` endpoints (`/api/building`, `/api/customer`, `/api/user`, `/api/contact`) handle JSON payloads.
3. **Service Layer:** Encapsulates business rules, DTO-to-Entity conversions, rental area parsing, BCrypt password encoding, and transactional updates.
4. **Repository & Database Layer:** Combines Spring Data `JpaRepository` interfaces with custom repository implementations (`BuildingRepositoryImpl`, `CustomerRepositoryCustomImpl`, `UserRepositoryImpl`, `RoleRepositoryImpl`) connected to the MySQL `estatecrm` database.

### 4.2 GUI Design

*[Insert screenshot of the EstateCRM Public Home Page (`http://localhost:8080/trang-chu`) here]*

*Figure 4.2.1: Public Home Page of EstateCRM*

*[Insert screenshot of the EstateCRM Admin Building List & Search Page (`http://localhost:8080/admin/building-list`) here]*

*Figure 4.2.2: Admin Building List and Search Page*

### 4.3 Database Design

The database schema in MySQL (`estatecrm`) consists of 6 primary entity tables (`user`, `role`, `building`, `rentarea`, `customer`) and 3 many-to-many join tables (`user_role`, `assignmentbuilding`, `assignmentcustomer`).

```mermaid
erDiagram
    USER {
        bigint id PK
        varchar username
        varchar fullname
        varchar password
        int status
        varchar email
    }
    ROLE {
        bigint id PK
        varchar name
        varchar code
    }
    BUILDING {
        bigint id PK
        varchar name
        varchar district
        varchar ward
        varchar street
        int floorarea
        int numberofbasement
        int rentprice
        varchar type
        varchar managername
        varchar managerphone
    }
    RENTAREA {
        bigint id PK
        int value
        bigint buildingid FK
    }
    CUSTOMER {
        bigint id PK
        varchar fullname
        varchar phone
        varchar email
        varchar companyname
        varchar demand
        varchar status
        tinyint is_active
    }

    USER }o--o{ ROLE : "user_role"
    BUILDING ||--o{ RENTAREA : "has"
    BUILDING }o--o{ USER : "assignmentbuilding"
    CUSTOMER }o--o{ USER : "assignmentcustomer"
```

*Figure 4.3: Entity Relationship (ER) Diagram of EstateCRM*

### 4.4 Implementation Details

#### 1. Frontend Implementation
- Built using JSP (`src/main/webapp/WEB-INF/views/`) with JSTL and Spring Form tag libraries (`<form:form>`).
- SiteMesh 2.4.2 (`decorators.xml`, `SiteMeshConfig.java`) applies consistent headers, sidebars, and footers across public (`/trang-chu`, `/gioi-thieu`, `/san-pham`, `/tin-tuc`, `/lien-he`), authentication (`/login`), and administrative (`/admin/*`) views.
- Administrative pages use the Ace Admin Bootstrap template and jQuery AJAX to submit forms, open staff assignment modals, and trigger deletions without full page reloads where appropriate.

#### 2. Backend Implementation
- `SpringBootWebApplication` extends `SpringBootServletInitializer` and bootstraps the Spring Boot application with embedded Tomcat 8.5.39.
- MVC controllers (`BuildingController`, `CustomerController`, `UserController`, `HomeController`) populate dropdown enums (`District`, `BuildingType`, `DistrictCode`) and model attributes for JSP rendering.
- REST controllers (`BuildingAPI`, `CustomerAPI`, `UserAPI`, `ContactAPI`) expose JSON endpoints for creating, updating, deleting, and assigning records.

#### 3. User Authentication and Authorization
- `WebSecurityConfig` configures `DaoAuthenticationProvider` backed by `CustomUserDetailService` and `BCryptPasswordEncoder`.
- `CustomUserDetailService` loads active users (`status = 1`) and maps each `RoleEntity` code to a `SimpleGrantedAuthority` (`ROLE_ADMIN`, `ROLE_MANAGER`, `ROLE_STAFF`, `ROLE_USER`).
- `CustomSuccessHandler` redirects `ADMIN`/`MANAGER`/`STAFF` users to `/admin/home` and `USER` accounts to `/trang-chu`.
- `DataInitializer` ensures the four roles (`ADMIN`, `MANAGER`, `STAFF`, `USER`) and a default `admin` account exist when starting with an empty database.

#### 4. Core Workflow Implementation
- **Building Search & Management:** `BuildingRepositoryImpl.findByKeys()` dynamically constructs native SQL queries with optional joins to `rentarea` and `assignmentbuilding`/`user` based on user-supplied filters. `BuildingServiceImpl.addOrUpdateBuilding()` maps DTO fields and replaces `RentAreaEntity` entries atomically.
- **Customer & Lead Management:** Public inquiries from `/lien-he` hit `POST /api/contact`, validated in `CustomerServiceImpl.addCustomer()`. Admin searches use `CustomerRepositoryCustomImpl.findByFields()` (JPQL with `isActive = 1`).
- **Staff Delegation:** Both `BuildingAPI` and `CustomerAPI` expose `GET /{id}` to retrieve all active `STAFF` users marked with `checked` status and `POST /assignment` to update `assignmentbuilding` or `assignmentcustomer`.

#### 5. Data Management
- Hibernate ORM with Spring Data JPA manages schema updates (`spring.jpa.hibernate.ddl-auto = update`) and persistence against MySQL (`estatecrm`).
- `JpaAuditingConfig` and `BaseEntity` automatically track `createddate`, `createdby`, `modifieddate`, and `modifiedby` across entities.
- User pagination in `/admin/user-list` is handled via Spring Data `PageRequest` and DisplayTag.

#### 6. Deployment / Execution
- Packaged as a `.war` archive via Maven (`pom.xml`) with embedded Tomcat support, runnable locally via IntelliJ IDEA (`SpringBootWebApplication`), `mvn spring-boot:run`, or via the included `Dockerfile`.

---

# CHAPTER 5
# TESTING AND RESULTS

### 5.1 Testing Methodology

#### 1. Unit Testing
Individual service and utility methods are verified for correctness, including phone number validation (`NumberUtils.isLong`), string checks (`StringUtils.check`), BCrypt password matching during password updates, and DTO-Entity conversions.

#### 2. Integration Testing
Testing is performed to ensure that JSP views, AJAX requests, Spring Boot controllers/REST APIs, service transactions, and MySQL persistence via Hibernate and native SQL queries work together seamlessly.

#### 3. Functional Testing
The system is tested to verify that all major features work as expected, including:
- User sign-up, login, logout, and role-based route protection
- Building creation, editing, deletion, and multi-criteria search
- Building-to-staff and customer-to-staff assignment
- Customer creation, demand updates, and soft deletion
- Public contact form submission into the customer database
- User account management, profile updates, and password changes

#### 4. System Testing
The complete application is tested end-to-end across public and admin workflows, from submitting an inquiry on `/lien-he` or registering on `/sign-up` to managing records in `/admin/building-list` and `/admin/customer-list`.

#### 5. User Interface Testing
All public and admin JSP pages are checked for proper navigation, SiteMesh layout rendering, modal behavior, English localization, and Indian location/currency display.

#### 6. Validation Testing
Forms and endpoints are tested with valid and invalid inputs (such as empty building names, invalid login credentials, duplicate usernames/emails, and mismatched password changes) to verify proper error handling and alerts.

### 5.2 Test Cases and Results

The following test cases verify the core functionalities of EstateCRM across authentication, building management, customer tracking, and user administration.

| Test Case ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC-01 | Login with valid `admin` credentials | User logs in and redirects to `/admin/home` | Pass |
| TC-02 | Login with invalid credentials | Redirects to `/login?incorrectAccount` with error alert | Pass |
| TC-03 | Public user sign-up on `/sign-up` | Account created with `USER` role and BCrypt password; redirects to `/login` | Pass |
| TC-04 | Unauthorized user accesses `/admin/home` | Access denied; redirects to `/login?accessDenied` | Pass |
| TC-05 | Add new building with rental areas | Building and associated `rentarea` records saved in MySQL | Pass |
| TC-06 | Search buildings using district, area, and price filters | Matching buildings returned via `BuildingRepositoryImpl` | Pass |
| TC-07 | Assign staff members to a building | `assignmentbuilding` join records updated in database | Pass |
| TC-08 | Submit contact form on `/lien-he` | Inquiry saved as a new record in `customer` table | Pass |
| TC-09 | Update customer service demand via modal | Customer `demand` updated and displayed in table | Pass |
| TC-10 | Soft-delete customer or user record | Record marked inactive (`is_active = 0` / `status = 0`) and hidden from active list | Pass |

*Table 5.2: Test Results of EstateCRM*

#### Testing Result
The test cases verify the core operations of EstateCRM, including Spring Security role enforcement, building CRUD and dynamic search, staff assignment modals, public lead capture, customer demand tracking, and user administration. All tested workflows execute as expected against the MySQL `estatecrm` database.

---

# CHAPTER 6
# CONCLUSION AND FUTURE WORK

### 6.1 Conclusion

EstateCRM is a full-stack web-based real estate and customer relationship management system built using Java, Spring Boot, Spring Security, Spring Data JPA, JSP, SiteMesh, and MySQL. It provides a unified platform for real estate agencies to showcase properties publicly while managing buildings, rental units, prospective customers, and staff assignments internally.

By replacing fragmented spreadsheets and manual inquiry logs with a structured 3-layer MVC application, EstateCRM streamlines multi-criteria property search, direct public lead capture, customer demand tracking, and staff task delegation. Role-based security controls (`ADMIN`, `MANAGER`, `STAFF`, `USER`), BCrypt password hashing, and JPA auditing ensure secure access and consistent tracking of record creation and updates.

Overall, EstateCRM demonstrates how Spring Boot and relational database design can be combined to deliver an organized, maintainable, and practical CRM solution for real estate operations.

### 6.2 Future Work

EstateCRM can be enhanced further with the following improvements:
1. **Dynamic Public Property Listings:** Connect `/san-pham` and `/trang-chu` property cards directly to live `BuildingEntity` records from MySQL instead of static showcase cards.
2. **File & Image Upload Management:** Add persistent image upload storage (local or cloud object storage) for building avatars and gallery photos.
3. **Automated Email & SMS Notifications:** Notify assigned staff members automatically when a new customer inquiry or building assignment is created.
4. **Analytics Dashboard:** Add charts and metrics on `/admin/home` showing total active buildings, leads by status, and staff conversion performance.
5. **REST API Security & JWT Integration:** Extend the existing JJWT dependencies into stateless token authentication for mobile clients or external integrations.
6. **Map Coordinate Integration:** Store latitude/longitude per building to render interactive property pins directly on the public property detail pages.

---

# APPENDIX

This appendix presents representative source code from EstateCRM implemented using Java 8, Spring Boot, Spring Security, Spring Data JPA, and MySQL.

### Sample Code:

#### 1. Application Entry Point (`SpringBootWebApplication.java`)
```java
@SpringBootApplication(exclude = { SecurityAutoConfiguration.class })
public class SpringBootWebApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(SpringBootWebApplication.class);
    }

    public static void main(String[] args) throws Exception {
        SpringApplication.run(SpringBootWebApplication.class, args);
    }
}
```
*Figure 7.1: Application Entry Point (`SpringBootWebApplication.java`)*

#### 2. Spring Security Configuration (`WebSecurityConfig.java`)
```java
@Override
protected void configure(HttpSecurity http) throws Exception {
    http.csrf().disable()
        .authorizeRequests()
            .antMatchers("/admin/**").hasAnyRole("MANAGER", "STAFF", "ADMIN")
            .antMatchers("/login", "/resource/**", "/trang-chu", "/api/**").permitAll()
        .and()
        .formLogin().loginPage("/login")
            .usernameParameter("j_username")
            .passwordParameter("j_password").permitAll()
            .loginProcessingUrl("/j_spring_security_check")
            .successHandler(myAuthenticationSuccessHandler())
            .failureUrl("/login?incorrectAccount")
        .and()
        .logout().logoutUrl("/logout").deleteCookies("JSESSIONID")
        .and().exceptionHandling().accessDeniedPage("/access-denied")
        .and().sessionManagement().maximumSessions(1).expiredUrl("/login?sessionTimeout");
}
```
*Figure 7.2.1: Source Code for User Authentication and Security (`WebSecurityConfig.java`)*

#### 3. Building REST API (`BuildingAPI.java`)
```java
@RestController
@RequestMapping("/api/building")
public class BuildingAPI {
    @Autowired
    private IUserService userService;
    @Autowired
    private BuildingService buildingService;

    @PostMapping
    public void addOrUpdateBuilding(@RequestBody BuildingDTO buildingDTO) {
        buildingService.addOrUpdateBuilding(buildingDTO);
    }

    @DeleteMapping("/{ids}")
    public void deleteBuilding(@PathVariable List<Long> ids) {
        buildingService.deleteBuilding(ids);
    }

    @GetMapping("/{id}")
    public AssignmentBuildingDTO getAssignmentBuilding(@PathVariable Long id) {
        return userService.getStaffsOfBuilding(id);
    }

    @PostMapping("/assignment")
    public void updateAssigmentBuilding(@RequestBody AssignmentBuildingRequest assignmentBuildingRequest) {
        userService.updateStaffsOfBuilding(assignmentBuildingRequest);
    }
}
```
*Figure 7.2.2: Source Code for Building REST API (`BuildingAPI.java`)*

#### 4. Customer REST API (`CustomerAPI.java`)
```java
@RestController
@RequestMapping("/api/customer")
public class CustomerAPI {
    @Autowired
    private CustomerService customerService;
    @Autowired
    private IUserService userService;

    @PostMapping
    public void addOrUpdateCustomer(@RequestBody CustomerDTO customerDTO) {
        customerService.addOrUpdateCustomer(customerDTO);
    }

    @GetMapping("/{id}")
    public AssignmentCustomerDTO getAssignmentCustomer(@PathVariable Long id) {
        return userService.getStaffsOfCustomer(id);
    }

    @PostMapping("/assignment")
    public void addAssignmentCustomer(@RequestBody AssignmentCustomerRequest assignmentCustomerRequest) {
        userService.updateStaffsOfCustomer(assignmentCustomerRequest);
    }

    @DeleteMapping("/{ids}")
    public void deleteCustomer(@PathVariable List<Long> ids) {
        customerService.deleteCustomers(ids);
    }
}
```
*Figure 7.2.3: Source Code for Customer Management and Assignment (`CustomerAPI.java`)*

---

## References

[1] Spring, "Spring Boot Reference Documentation." [Online]. Available: https://docs.spring.io/spring-boot/index.html  
[2] Spring, "Spring Security Reference Documentation." [Online]. Available: https://docs.spring.io/spring-security/site/docs/current/reference/html5/  
[3] Spring, "Spring Data JPA Reference Documentation." [Online]. Available: https://docs.spring.io/spring-data/jpa/docs/current/reference/html/  
[4] Oracle, "Java SE 8 Documentation." [Online]. Available: https://docs.oracle.com/javase/8/docs/  
[5] MySQL, "MySQL 8.0 Reference Manual." [Online]. Available: https://dev.mysql.com/doc/refman/8.0/en/  
[6] Hibernate, "Hibernate ORM Documentation." [Online]. Available: https://hibernate.org/orm/documentation/  
[7] Apache, "Apache Maven Documentation." [Online]. Available: https://maven.apache.org/guides/  
[8] IEEE, "IEEE Reference Guide." [Online]. Available: https://ieeeauthorcenter.ieee.org/wp-content/uploads/IEEE-Reference-Guide.pdf  
