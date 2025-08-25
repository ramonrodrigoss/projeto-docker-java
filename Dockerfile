FROM maven:3.9.9-eclipse-temurin-17 AS build #Essa imagem usa o Mavem para criar o build do projeto Java
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests #Aqui ele vai criar o build e ignorar os testes


FROM eclipse-temurin:17-jre-alpine #Essa imagem usa o JRE do Java para rodar a aplicação
WORKDIR /app
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar app.jar # Aqui ele vai copiar o arquivo .jar gerado no builld
EXPOSE 8080 #informa a porta que a aplicação vai rodar
ENTRYPOINT ["java", "-jar", "app.jar"]
