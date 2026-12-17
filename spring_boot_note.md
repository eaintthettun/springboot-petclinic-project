## How this app starts

The command

```powershell
mvn spring-boot:run
```

asks Maven to build the project and start its Spring Boot application. You don’t run a Java file manually.

### 1. Maven prepares the app

Maven reads [pom.xml](</D:/springboot-petclinic-project/pom.xml>) to find the Java version, Spring Boot plugin, and libraries. On the first run, it downloads dependencies such as Spring MVC, Thymeleaf, JPA, and the MySQL driver. Then it compiles the Java source.

### 2. Spring Boot starts

Maven launches the `main` method in [SbPetclinicApplication.java](</D:/springboot-petclinic-project/src/main/java/com/pet_clinic/sb_petclinic/SbPetclinicApplication.java>). The call to `SpringApplication.run(...)` starts Spring Boot.

`@SpringBootApplication` tells Spring to configure the app and scan this class’s package and its subpackages. During startup, Spring discovers the controllers, repositories, and model classes and creates the objects the app needs.

### 3. Spring loads settings and connects to MySQL

Spring reads [application.properties](</D:/springboot-petclinic-project/src/main/resources/application.properties>). It also imports the optional `.env` file from the project folder; that file supplies the local database URL, username, and password.

Spring Boot uses the MySQL driver and JPA/Hibernate to connect to the database. **The `petclinic` database must already exist**, and MySQL Server must be running. Workbench alone is only the client used to manage MySQL.

### 4. The app initializes the tables and sample records

This project uses SQL scripts for database setup. When the app starts, Spring runs [schema.sql](</D:/springboot-petclinic-project/src/main/resources/db/mysql/schema.sql>) to create the tables, then [data.sql](</D:/springboot-petclinic-project/src/main/resources/db/mysql/data.sql>) to insert sample clinic records.

So Hibernate maps Java objects to database tables, but these SQL scripts create the tables and seed the sample data.

### 5. The web server starts

Spring Boot starts the embedded Tomcat web server, which listens on port **8080** by default. Open [http://localhost:8080](http://localhost:8080) after startup completes.

The project also has a `ServletInitializer` for deploying the WAR to an external servlet container. That class is for that deployment style; the `mvn spring-boot:run` command starts the app with its embedded server.

### 6. A request flows through the app

For example, when you open the owners page:

1. The browser sends a request to `/owners`.
2. `OwnerController` handles it and asks `OwnerRepository` for owner records.
3. The repository uses JPA/Hibernate to query MySQL.
4. The controller gives the records to a Thymeleaf template.
5. Thymeleaf renders the HTML and Spring sends it back to the browser.

To stop the running app, press **Ctrl+C** in the terminal. If startup fails, check that MySQL Server is running and that the credentials in `.env` match your MySQL account.