# this maven builds the project and creates a war file
FROM maven:3.9-eclipse-temurin-17 AS build

#this is the working directory inside the container
WORKDIR /app

# copy the pom.xml file to the working directory
COPY pom.xml .

# download the dependencies to the local repository
RUN mvn -B -ntp dependency:go-offline

# copy the source code to the working directory
COPY src ./src

# build the project and create a war file
RUN mvn -B -ntp -DskipTests package

# this is the final image that will be used to run the application
FROM eclipse-temurin:17-jre-alpine
# this is the working directory inside the container
WORKDIR /app

# copy only the war file from the build stage to the working directory
COPY --from=build /app/target/*.war app.war

# expose the port that the application will run on
EXPOSE 8080

# run the application
ENTRYPOINT ["java", "-jar", "/app/app.war"]
