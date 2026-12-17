# JSP, Servlets and JDBC: practice

My practice code for Chad Darby's Udemy course "JSP, Servlets and JDBC for Beginners: Build a Database App".
I type every line myself. The instructor's code is only for comparing after I finish.

## My stack (newer than the videos)

| Part | In the videos | What I use |
|---|---|---|
| Server | Tomcat 9 (`javax.*`) | Tomcat 11.0.29 (`jakarta.*`) |
| Java | 8 | 25 (Temurin, via SDKMAN) |
| JSTL jars | javax JSTL 1.2.1 | Jakarta Tags 3.0 (api 3.0.2 + impl 3.0.1) |
| MySQL driver | Connector/J 5.1 / 8 | Connector/J 26.10.0 |
| IDE | Eclipse | Eclipse IDE for Enterprise Java and Web Developers (latest) |
| SQL client | MySQL Workbench | MySQL Workbench |

Why Tomcat 11 and what changes from the videos: see [JAKARTA-CHANGES.md](JAKARTA-CHANGES.md).

## This folder

This folder is also my **Eclipse workspace**. Eclipse adds one folder per project when I create it:

| Project | Course sections |
|---|---|
| `jspdemo/` | 3 to 5 (JSP basics, forms, sessions, cookies) |
| `tagdemo/` | 6 to 8 (JSTL core, functions, i18n) |
| `servletdemo/` | 9 to 10 (servlets, MVC) |
| `web-student-tracker/` | 11 to 17 (the JDBC database app) |

## Outside this repo

| Path | What |
|---|---|
| `~/Developer/servers/apache-tomcat-11.0.29` | Tomcat |
| `~/Courses/luv2code-jsp-servlets/reference/` | Instructor's source code and PDFs (javax, compare only) |
| `~/Courses/luv2code-jsp-servlets/jars/` | JSTL and MySQL driver jars. I copy them into each project's `src/main/webapp/WEB-INF/lib` |

Jars are not committed (see `.gitignore`). After a fresh clone, run `scripts/setup-mac.sh` and copy the jars again.

## Files

- [SETUP.md](SETUP.md): one-time setup on my Mac, step by step
- [JAKARTA-CHANGES.md](JAKARTA-CHANGES.md): what to type differently from the videos
- [PROGRESS.md](PROGRESS.md): lecture checklist
- [LEARNING_LOG.md](LEARNING_LOG.md): one entry per session
- [MENTOR_INSTRUCTIONS.md](MENTOR_INSTRUCTIONS.md): rules for any AI helping me
