# Spring Boot PetClinic

A server-rendered pet clinic management application for owners, pets, veterinarians, specialties, and visits. It uses Spring Boot, Java, Thymeleaf, Spring Data JPA, and MySQL.

## Live demo - https://springboot-petclinic-1-0.onrender.com/

## Features

- Search for pet owners and veterinarians, view their details, and create or edit their records.
- Add and update pets for an owner, including pet type and birth date.
- Record visits for pets and view visit history.
- Add specialties to veterinarians.
- Paginate owner and veterinarian lists.
- Validate form input and display field-level errors.
- Load sample clinic records into MySQL on startup and render pages with Bootstrap and Font Awesome.
- Provide localized messages in English, German, and Spanish.

## System overview

![PetClinic system overview](src/main/resources/static/resources/images/system_photo.png)

## Database ER diagram

![PetClinic database entity relationship diagram](src/main/resources/static/resources/images/petclinic%20ER-diagram_2026-12-18T08_47_11.367Z.png)

## Requirements

- [JDK 17](https://adoptium.net/temurin/releases/?version=17) (the JDK includes the Java runtime and compiler)
- [Apache Maven 3.6.3 or newer](https://maven.apache.org/download.cgi)
- [MySQL Server](https://dev.mysql.com/downloads/mysql/) running locally or at a reachable host
- Git

Confirm Java and Maven are available in a new terminal:

```powershell
java -version
mvn -version
```

The Java output should show version 17. If either command is not recognized, install the software and add its `bin` directory to your Windows `Path`.

## Clone the repository

```powershell
git clone https://github.com/eaintthettun/springboot-petclinic-project.git
cd springboot-petclinic-project
```

## Configure MySQL

Create a database and a local application user in MySQL Workbench or the MySQL command-line client. For example:

```sql
CREATE DATABASE petclinic;
CREATE USER 'petclinic'@'localhost' IDENTIFIED BY 'choose-a-password';
GRANT ALL PRIVILEGES ON petclinic.* TO 'petclinic'@'localhost';
```

Set the connection in the root `.env` file (it is ignored by Git). Replace the sample password with the one chosen above:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/petclinic
spring.datasource.username=petclinic
spring.datasource.password=choose-a-password
```

On startup, Spring runs the MySQL schema and sample-data scripts from `src/main/resources/db/mysql/`. The `petclinic` database must exist first.

## Build and run

From the project directory, run:

```powershell
mvn spring-boot:run
```

When startup completes, open [http://localhost:8080](http://localhost:8080). Stop the application with `Ctrl+C` in the terminal.

## Docker compose

- If you want to create a docker image, run ```docker build -t sb-petclinic:1.0 .```
- If you want to create a container from image, run ```docker run -d -p 8080:8080 --env-file .env --name petclinic sb-petclinic:1.0```
- run ```docker compose up -d --build``` whenever there is new code changes
     - up — creates and starts the container.
     - -d — runs in the background.
     - --build — builds the Docker image before starting.

## Pushing the image to docker hub
- ```docker tag sb-petclinic:1.0 eaintthettun/springboot-petclinic:1.0``` where sb-petclinic:1.0=image_name:tag & eaintthettun/springboot-petclinic:1.0=docker_hub_username/dockerhub_repo_name:tag
- to push the image to docker repo, run ```docker push eaintthettun/springboot-petclinic:1.0```

## Main technologies

- Java 17 and Spring Boot 4.2.0
- Spring MVC and Thymeleaf for web pages
- Spring Data JPA and MySQL Connector/J for persistence
- Bootstrap 5.3.9 and Font Awesome 7.3.1 for frontend assets
