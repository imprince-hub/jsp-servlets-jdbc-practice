# One-time setup (MacBook, Apple M4)

About 30 to 40 minutes. Do the steps in order.
Steps 1 to 7 are needed before lecture 15. Step 8 is for Section 6, step 9 is for Section 11.

## 0. Check what I already have

Open a new Terminal and run:

```bash
java -version                       # should say 25 (Temurin)
echo $JAVA_HOME                     # should point into ~/.sdkman/candidates/java
/usr/local/mysql/bin/mysql --version
```

DBeaver is already installed. I use it instead of MySQL Workbench.

## 1. Put this folder in place

Unzip so the folder ends up here:

```
~/Developer/java/jsp-servlets-jdbc-practice
```

## 2. Run the setup script

```bash
cd ~/Developer/java/jsp-servlets-jdbc-practice
bash scripts/setup-mac.sh
```

It downloads Tomcat 11.0.29, the two Jakarta JSTL jars and the MySQL driver, and checks each file's checksum.
It ends with "Done" and a list of paths. Run it again any time; it skips what is already there.

## 3. Test Tomcat alone (lecture 10)

```bash
~/Developer/servers/apache-tomcat-11.0.29/bin/startup.sh
```

Open http://localhost:8080. The Tomcat page should say **Apache Tomcat/11.0.29**. Then stop it:

```bash
~/Developer/servers/apache-tomcat-11.0.29/bin/shutdown.sh
```

Always stop it here. Later Eclipse starts its own Tomcat, and two cannot share port 8080.

## 4. Get the course files (lecture 2)

Lecture 2 > Resources has three zips:
`jsp-tutorial-source-code-v6.zip`, `jsp-servlet-jdbc-source-code-v1.zip`, `jsp-servlets-all-pdfs.zip`.

Download them and unzip all three into:

```
~/Courses/luv2code-jsp-servlets/reference/
```

This is the instructor's code (javax). I only compare with it after I finish a lecture.

## 5. Install Eclipse (lecture 12)

1. Go to https://www.eclipse.org/downloads/packages/
2. Find **Eclipse IDE for Enterprise Java and Web Developers** and click **macOS AArch64** (that is Apple silicon).
3. Open the `.dmg` and drag Eclipse into Applications.
4. Start Eclipse. For **Workspace**, choose:
   `~/Developer/java/jsp-servlets-jdbc-practice`
   (In the folder dialog, press **Cmd+Shift+G** and paste the path.)

## 6. Tell Eclipse to use JDK 25

1. **Eclipse > Settings** (older versions: Preferences) > **Java > Installed JREs**.
2. **Add > Standard VM > Next**.
3. JRE home: click **Directory**, press **Cmd+Shift+G**, paste the path from `echo $JAVA_HOME`. Finish.
4. Tick the new JDK 25 entry so it is the default. Apply.
5. **Java > Compiler**: Compiler compliance level **25**. Apply and Close.

## 7. Connect Eclipse to Tomcat (lecture 13)

1. **Window > Show View > Servers**. (If it is not in the list: Other > Server > Servers.)
2. Click the link "No servers are available. Click this link to create a new server".
3. **Apache > Tomcat v11.0 Server** > Next.
4. Tomcat installation directory: `~/Developer/servers/apache-tomcat-11.0.29` (Cmd+Shift+G again).
5. JRE: pick the JDK 25 entry > Finish.
6. Right-click the server > **Start**. The Console should end with `Server startup in [...] milliseconds`.

Note: `http://localhost:8080/` shows **404** when Eclipse runs Tomcat. That is normal. Eclipse runs Tomcat without its home page. My pages will be at `http://localhost:8080/<project>/<page>.jsp`.

### First project (lecture 15)

**File > New > Dynamic Web Project**:

| Field | Value |
|---|---|
| Project name | `jspdemo` |
| Target runtime | Apache Tomcat v11.0 |
| Dynamic web module version | 6.1 |

Next, Next. On the Web Module page keep **Content directory = `src/main/webapp`** and tick **Generate web.xml deployment descriptor**. Finish.

The video says `WebContent`; mine says `src/main/webapp`. Same thing (see JAKARTA-CHANGES.md, Rule 5).

Now watch lecture 15 and type along.

## 8. Before Section 6 (JSTL)

When the course makes `tagdemo` (lecture 44), copy the two JSTL jars:

```bash
cp ~/Courses/luv2code-jsp-servlets/jars/jakarta.servlet.jsp.jstl*.jar \
   ~/Developer/java/jsp-servlets-jdbc-practice/tagdemo/src/main/webapp/WEB-INF/lib/
```

In Eclipse, right-click the project > **Refresh**. Do not use the course's JSTL download link.

## 9. Before Section 11 (MySQL)

1. Make sure MySQL is running: **System Settings > MySQL**.
2. In DBeaver, connect as `root`. Open and run (Execute Script, Option+X) these two files, in this order:
   - `~/Courses/luv2code-jsp-servlets/reference/jsp-servlet-jdbc-source-code/sql-scripts/01-create-user.sql`
   - `.../sql-scripts/02-student-tracker.sql`
3. Check: make a new DBeaver connection as `webstudent` / `webstudent`. You should see the `web_student_tracker` database with a `student` table.
   If DBeaver says `Public Key Retrieval is not allowed`: Edit Connection > Driver properties > set `allowPublicKeyRetrieval` to `true`.
4. When the course makes `web-student-tracker`, copy the driver and the JSTL jars (JSTL is used from lecture 89):
   ```bash
   cp ~/Courses/luv2code-jsp-servlets/jars/*.jar \
      ~/Developer/java/jsp-servlets-jdbc-practice/web-student-tracker/src/main/webapp/WEB-INF/lib/
   ```
   Then right-click the project in Eclipse > **Refresh**.
5. For `context.xml` (lecture 79), use the fixed version in JAKARTA-CHANGES.md, Rule 7. **Skip the `ALTER USER` step in lecture 80.**

## 10. Put it on GitHub

Same as my other practice repos. On GitHub: **+ > New repository**, name `jsp-servlets-jdbc-practice`, Public, and leave README, .gitignore and license **unticked**.

```bash
git config --global user.email      # should print my noreply address
cd ~/Developer/java/jsp-servlets-jdbc-practice
git init -b main
git add .
git commit -m "Set up JSP, Servlets and JDBC practice repo"
git remote add origin https://github.com/imprince-hub/jsp-servlets-jdbc-practice.git
git push -u origin main
```

`.gitignore` already keeps out Eclipse's `.metadata/`, the `Servers/` project, build output and jars.

## Daily routine

1. Open Eclipse (it opens this folder as the workspace).
2. Watch a lecture and type the code myself.
3. Right-click the page or servlet > **Run As > Run on Server**.
4. Compare with `~/Courses/luv2code-jsp-servlets/reference/` only after mine works or I am stuck.
5. Tick the lecture in PROGRESS.md, add a LEARNING_LOG.md entry, commit and push.
6. Stop Tomcat in the Servers view before running a Spring Boot app (both use port 8080).
