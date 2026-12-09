# Plantilla Spring Boot

Plantilla mínima de Spring Boot amb Spring MVC, validació, Thymeleaf, Spring Data JPA, Hibernate i MySQL.
Requisits per executar-la localment: Java 25, Maven i Docker Compose.

### Arrencar l'aplicació i la base de dades

Des de l'arrel del projecte, executa:

```sh
docker compose up --build
```

L'aplicació queda disponible a [http://localhost:8080](http://localhost:8080), phpMyAdmin a
[http://localhost:8083](http://localhost:8083) i MySQL al port `3306`. La base de dades és `springbootdb`;
les credencials locals són `root` / `root`.

Hibernate crea i actualitza les taules segons les entitats JPA de l'aplicació (`ddl-auto=update`).
Els scripts `src/main/resources/database/schema.sql` i `data.sql` s'executen en cada inici:
el primer defineix una taula d'exemple i el segon hi carrega dades de prova. Substitueix-los o amplia'ls
per adaptar-los al teu projecte.
Per a entorns de producció, configura les credencials amb secrets i utilitza una eina de migracions
com Flyway o Liquibase en lloc de `update`.

Per aturar els contenidors, fes servir `docker compose down`. Les dades de MySQL es conserven al volum
`mysql_data`.

### Executar l'aplicació localment

Arrenca només MySQL amb `docker compose up -d mysql` i, en un altre terminal, executa:

```sh
mvn spring-boot:run
```

La configuració per defecte de `application.properties` connecta amb aquesta instància local. El codi Java
està sota `cat.liceu`, que és el package base escanejat automàticament per Spring.

### Estructura del projecte

- `controllers`: controladors web; `HomeController` serveix la pàgina inicial.
- `service`: lògica de negoci.
- `repo`: repositoris de Spring Data JPA.
- `models`: models i entitats JPA.
- `dto`: objectes de transferència de dades.
- `form`: objectes per als formularis web.
- `src/main/resources/templates`: pàgines HTML de Thymeleaf.
- `src/main/resources/static/css` i `src/main/resources/static/js`: fulls d'estil i JavaScript.
- `src/main/resources/database`: scripts SQL per a l'esquema i les dades de prova.
