# What to type differently from the videos

The videos use **Tomcat 9**, where every web API starts with `javax.`.
I use **Tomcat 11**, where the same APIs start with `jakarta.`.
The classes, methods and ideas are the same. Only the package name and a few setup details change.

Everything in this file was tested on Tomcat 11.0.29 with Java 21 and MySQL 8.0 (30 Nov 2026): JSP basics, JSTL core/fmt/fn tags, i18n, servlets, web.xml params, MVC forward, sessions, cookies, the JNDI DataSource, and a Maven-built WAR.

---

## Why Tomcat 11 and not Tomcat 9

- **Spring Boot 4 (my Chad Darby course) runs on Jakarta EE 11 and embedded Tomcat 11.** If I learn `jakarta.servlet` now, it is the same package I will see in Spring. If I learn `javax.servlet`, I will have to unlearn it in a few weeks.
- **Tomcat 9.0.x support ends on 31 March 2027.** A 9.1.x branch will get fixes until the end of 2030, but the Tomcat team itself asks Tomcat 9 users to move to a newer version.
- **The change is small.** Mostly imports and two jar files. Eclipse fixes most imports for me.

Tomcat 10.1 would also work (it is `jakarta` too), but 11 is the current line and matches Spring Boot 4.

---

## Rule 1: imports

| Video shows | I type |
|---|---|
| `import javax.servlet.*;` | `import jakarta.servlet.*;` |
| `import javax.servlet.http.*;` | `import jakarta.servlet.http.*;` |
| `import javax.servlet.annotation.WebServlet;` | `import jakarta.servlet.annotation.WebServlet;` |
| `import javax.annotation.Resource;` | `import jakarta.annotation.Resource;` |

Shortcut: type the class name (like `HttpServlet`) and press **Cmd+Shift+O** (Organize Imports). With Tomcat 11 as the project runtime, only the `jakarta` version exists, so Eclipse picks it.

## Rule 2: do NOT change these

These belong to plain Java (Java SE), not to the web APIs. They keep `javax`:

- `javax.sql.DataSource`
- `javax.naming.*` (InitialContext, used for JNDI lookups)
- everything in `java.sql.*` (Connection, PreparedStatement, ResultSet)

So `StudentDbUtil` (the JDBC class) needs **no** change. Only servlets change.

## Rule 3: JSTL jars

Use the two Jakarta jars from `~/Courses/luv2code-jsp-servlets/jars/`:

- `jakarta.servlet.jsp.jstl-api-3.0.2.jar`
- `jakarta.servlet.jsp.jstl-3.0.1.jar`

Do **not** use the zip from luv2code.com/downloadjstl or the `javax.servlet.jsp.jstl-1.2.1` jars. On Tomcat 11 they fail with:
`NoClassDefFoundError: javax/servlet/jsp/tagext/TagLibraryValidator`

## Rule 4: taglib lines

The course's old lines **still work** with the Jakarta jars (tested):

```jsp
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
```

The new short names do the same thing. I use these:

```jsp
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
```

## Rule 5: folder names in Eclipse

New Eclipse versions changed the default folders of a Dynamic Web Project. Same job, new name:

| Video shows | My Eclipse shows |
|---|---|
| `src` | `src/main/java` |
| `WebContent` | `src/main/webapp` |
| `WebContent/WEB-INF/lib` | `src/main/webapp/WEB-INF/lib` |

This is the same layout as Maven and Spring Boot, so I keep it.

## Rule 6: web.xml

Let Eclipse create it (tick "Generate web.xml deployment descriptor" in the project wizard). Its top looks like this:

```xml
<web-app xmlns="https://jakarta.ee/xml/ns/jakartaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="https://jakarta.ee/xml/ns/jakartaee https://jakarta.ee/xml/ns/jakartaee/web-app_6_1.xsd"
         version="6.1">
```

From the course, copy only the parts **inside** `<web-app>` (like `<context-param>` or `<servlet>`). Those did not change.

---

## Rule 7: MySQL and context.xml (Sections 11 to 15)

My MySQL is new (installed Oct 2026). New MySQL logs users in with `caching_sha2_password`. The course's settings were made for old MySQL. The first three rows below were tested; the last one comes from MySQL's own release notes:

| Course setting | What happens now |
|---|---|
| URL `...?useSSL=false` | Fails: `Public Key Retrieval is not allowed` |
| `driverClassName="com.mysql.jdbc.Driver"` | Works, but logs "This is deprecated" |
| `maxActive="20"` and `maxWait="10000"` | **Ignored.** Tomcat logs "Property maxActive is not used in DBCP2" and uses 8 connections |
| Lecture 80: `ALTER USER ... mysql_native_password` | Fails on MySQL 8.4 and 9.x. That login method is off (8.4) or removed (9.0+) |

This is the course's `context.xml` with the four fixes (`src/main/webapp/META-INF/context.xml`):

```xml
<Context>

  <Resource name="jdbc/web_student_tracker"
            auth="Container" type="javax.sql.DataSource"
            maxTotal="20" maxIdle="5" maxWaitMillis="10000"
            username="webstudent" password="webstudent"
            driverClassName="com.mysql.cj.jdbc.Driver"
            url="jdbc:mysql://localhost:3306/web_student_tracker?useSSL=false&amp;allowPublicKeyRetrieval=true"/>

</Context>
```

What changed and why:
1. `maxActive` became `maxTotal`, `maxWait` became `maxWaitMillis` (Tomcat's pool has used these names since Tomcat 8).
2. `com.mysql.jdbc.Driver` became `com.mysql.cj.jdbc.Driver`.
3. `allowPublicKeyRetrieval=true` lets the driver log in without SSL. This is fine for a local learning database, not for a real server.
4. In XML, `&` must be written as `&amp;`. A plain `&` breaks the whole file and the app does not start.

Driver jar: `mysql-connector-j-26.10.0.jar` from `~/Courses/luv2code-jsp-servlets/jars/` into `web-student-tracker/src/main/webapp/WEB-INF/lib`. Remove any old `mysql-connector-java-5.x` or `8.x` jar.

`type="javax.sql.DataSource"` stays `javax` (Rule 2).

---

## Lecture by lecture

| Lecture | What is different for me |
|---|---|
| 9, 11 | Windows only. Skip |
| 10 | Tomcat 11.0.29 is already installed by `scripts/setup-mac.sh`. Watch the video for the start/stop test |
| 12 | Download "Eclipse IDE for Enterprise Java and Web Developers", **macOS AArch64** |
| 13 | Pick **Apache > Tomcat v11.0 Server**, JRE = my JDK 25 |
| 14 | Port check: `lsof -nP -iTCP:8080 -sTCP:LISTEN`. A running Spring Boot app also uses 8080 |
| 15 | New Dynamic Web Project: runtime **Apache Tomcat v11.0**, module version **6.1**, tick "Generate web.xml" |
| 19 | Java classes go in `src/main/java` |
| 40 to 42, 44 | Rule 3 (Jakarta jars) and Rule 5 (`src/main/webapp/WEB-INF/lib`) |
| 43 to 51 | Rule 4 (taglib lines) |
| 52 to 56 | `.properties` files go in a package under `src/main/java`. No other change |
| 57 to 66 | Rule 1. "New > Servlet" in Eclipse should write `jakarta` imports for a Tomcat 11 project; if you see `javax`, change it. Rule 6 for web.xml |
| 67 to 73 | Rule 1 (`RequestDispatcher` is `jakarta.servlet.RequestDispatcher`) |
| 76, 77 | MySQL is already installed. Skip the install part |
| 78 | Run the two SQL scripts in DBeaver. They work as they are |
| 79 to 82 | Rule 7. Skip the `ALTER USER` step in 80 |
| 81 | `@Resource` is `jakarta.annotation.Resource`. `DataSource` stays `javax.sql` |
| 84 to 104 | Rule 1 in the servlet. `StudentDbUtil` has no change (Rule 2) |
| 107 | Same steps. Export the WAR and put it in Tomcat 11's `webapps` folder |
| 108 | The instructor's projects are `javax` + `WebContent`. Import them only to read. See "Run the instructor's code" below |
| 113, 114 | Use the Maven dependencies below |

---

## Maven version (lectures 113 and 114)

The course's Maven FAQ lists `javax` dependencies. For Tomcat 11 use these. I built a WAR with them and ran it on Tomcat 11.

```xml
<packaging>war</packaging>

<properties>
  <maven.compiler.release>25</maven.compiler.release>
  <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
</properties>

<dependencies>
  <!-- Servlet API: Tomcat already has it, so "provided" -->
  <dependency>
    <groupId>jakarta.servlet</groupId>
    <artifactId>jakarta.servlet-api</artifactId>
    <version>6.1.0</version>
    <scope>provided</scope>
  </dependency>
  <!-- @Resource: Tomcat already has it -->
  <dependency>
    <groupId>jakarta.annotation</groupId>
    <artifactId>jakarta.annotation-api</artifactId>
    <version>3.0.0</version>
    <scope>provided</scope>
  </dependency>
  <!-- JSTL: API + implementation -->
  <dependency>
    <groupId>jakarta.servlet.jsp.jstl</groupId>
    <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
    <version>3.0.2</version>
  </dependency>
  <dependency>
    <groupId>org.glassfish.web</groupId>
    <artifactId>jakarta.servlet.jsp.jstl</artifactId>
    <version>3.0.1</version>
  </dependency>
  <!-- MySQL driver -->
  <dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>26.10.0</version>
    <scope>runtime</scope>
  </dependency>
</dependencies>

<build>
  <plugins>
    <plugin>
      <groupId>org.apache.maven.plugins</groupId>
      <artifactId>maven-war-plugin</artifactId>
      <version>3.4.0</version>
    </plugin>
  </plugins>
</build>
```

Note: the MySQL driver's Maven name changed from `mysql:mysql-connector-java` (old) to `com.mysql:mysql-connector-j` (new).

---

## Run the instructor's original code (optional)

Tomcat 11 can convert old `javax` apps by itself. I tested this:

1. Make a folder `webapps-javaee` inside the Tomcat folder (next to `webapps`).
2. Put a WAR of the instructor's project in it.
3. Start Tomcat. It converts the WAR to `jakarta` and deploys it from `webapps`.

Useful when I want to see the finished app running before I build mine.

---

## Errors I may see, and the fix

| Error | Cause | Fix |
|---|---|---|
| `The import javax.servlet cannot be resolved` | Typed the video's import | Rule 1 |
| `NoClassDefFoundError: javax/servlet/jsp/tagext/...` | Old JSTL jars | Rule 3 |
| `Unable to find taglib [c] for URI: [jakarta.tags.core]` | JSTL jars missing from `WEB-INF/lib` | Rule 3, then restart Tomcat |
| `Public Key Retrieval is not allowed` | Old JDBC URL | Rule 7 |
| `Property maxActive is not used in DBCP2` | Old pool names | Rule 7 |
| `Parse error in context.xml` | A plain `&` in the URL | Write `&amp;` |
| `Access denied for user 'webstudent'@'localhost'` | User not created | Run `01-create-user.sql` again |
| `Communications link failure` | MySQL is not running | System Settings > MySQL > Start |
| `Several ports (8005, 8080) ... are already in use` | Another Tomcat or a Spring Boot app is running | Stop it, or see lecture 14 |
| 404 at `http://localhost:8080/` from Eclipse | Normal. Eclipse does not deploy Tomcat's home page | Open `http://localhost:8080/<project>/<page>.jsp` |
