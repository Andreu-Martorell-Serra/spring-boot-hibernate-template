# Spring Boot Hibernate Template

A web application template built with Spring Boot, Spring MVC, Thymeleaf,
validation, Spring Data JPA, Hibernate, and MySQL. It includes a starter page,
example SQL scripts, and a local Docker Compose setup.

## Requirements

- Java 25
- Docker Desktop with Docker Compose
- Maven 3.9 or later, only if you want to run the application outside Docker

## Quick start with Docker Compose

1. Copy the example environment file:

   ```powershell
   Copy-Item .env.example .env
   ```

   On macOS or Linux, use `cp .env.example .env`.
2. Start the application and services:

   ```sh
   docker compose up --build
   ```
3. Open:
   - Application: http://localhost:8080
   - phpMyAdmin: http://localhost:8083

The database is only accessible from the local machine on port 3306. The
credentials in `.env.example` are for local development only; change them
before using this configuration in any shared environment. The `.env` file is
excluded from Git.

To stop the services, run `docker compose down`. MySQL data is preserved in the
`mysql_data` volume. To remove it, run `docker compose down --volumes`.

## Run locally with Maven

Start only MySQL with `docker compose up -d mysql`, then run this command in
another terminal:

```sh
mvn spring-boot:run
```

The local configuration uses the development values in `.env.example`. Maven
does not load `.env` automatically. In PowerShell, set the variables before
starting the application:

```powershell
$env:SPRING_DATASOURCE_USERNAME = "springboot"
$env:SPRING_DATASOURCE_PASSWORD = "local-app-password"
mvn spring-boot:run
```

On macOS or Linux, run
`SPRING_DATASOURCE_USERNAME=springboot SPRING_DATASOURCE_PASSWORD=local-app-password mvn spring-boot:run`.

## Configuration

Properties can be set using environment variables:

| Variable | Local default | Purpose |
| --- | --- | --- |
| `SPRING_DATASOURCE_URL` | `jdbc:mysql://localhost:3306/springbootdb` | JDBC URL |
| `SPRING_DATASOURCE_USERNAME` | `springboot` | Application database user |
| `SPRING_DATASOURCE_PASSWORD` | `local-app-password` | Local database password |
| `SPRING_JPA_HIBERNATE_DDL_AUTO` | `update` | Hibernate schema strategy |
| `SPRING_SQL_INIT_MODE` | `always` | SQL script initialization |

The default values are intended for local development, not production. For
production, provide credentials through secrets, disable SQL initialization
(`SPRING_SQL_INIT_MODE=never`), and replace
`SPRING_JPA_HIBERNATE_DDL_AUTO=update` with versioned migrations using Flyway or
Liquibase and an appropriate Hibernate schema strategy.

The `src/main/resources/database/schema.sql` and `data.sql` files create and
populate example data during local startup. Adapt or remove them for your
project. Hibernate can also update JPA entities using the `update` strategy.

## Project structure

- `src/main/java/cat/liceu/controller`: web controllers.
- `src/main/java/cat/liceu/entity`: domain entities and models.
- `src/main/java/cat/liceu/repo`: Spring Data repositories.
- `src/main/java/cat/liceu/service`: business logic.
- `src/main/java/cat/liceu/dto`: data transfer objects.
- `src/main/java/cat/liceu/form`: form objects and validation.
- `src/main/resources/templates`: Thymeleaf pages.
- `src/main/resources/static`: CSS and JavaScript.
- `src/main/resources/database`: example SQL scripts.

The Spring base package is `cat.liceu`. Change it to your project's package
when you start development.

## Verification

Run the build and packaging checks with:

```sh
mvn verify
```

GitHub Actions runs the same verification with Java 25 on every push and pull
request.

## License

This project is distributed under the MIT License. See [LICENSE](LICENSE).
