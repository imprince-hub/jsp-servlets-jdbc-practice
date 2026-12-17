#!/usr/bin/env bash
#
# One-time setup for Chad Darby's "JSP, Servlets and JDBC for Beginners" on macOS.
#
# What it does:
#   1. Downloads Apache Tomcat 11 into ~/Developer/servers and checks its SHA-512.
#   2. Downloads the Jakarta JSTL jars and the MySQL driver from Maven Central
#      into ~/Courses/luv2code-jsp-servlets/jars and checks their SHA-1.
#   3. Makes ~/Courses/luv2code-jsp-servlets/reference for the instructor's zips.
#   4. Tells you if something is already using port 8080.
#
# It does not install Eclipse or MySQL, and it does not touch your shell config.
# Safe to run again: it skips anything that is already there.
#
# Run:  bash scripts/setup-mac.sh

set -euo pipefail

TOMCAT_VERSION="11.0.29"
JSTL_API_VERSION="3.0.2"
JSTL_IMPL_VERSION="3.0.1"
MYSQL_J_VERSION="26.10.0"

SERVERS_DIR="$HOME/Developer/servers"
COURSE_DIR="$HOME/Courses/luv2code-jsp-servlets"
JARS_DIR="$COURSE_DIR/jars"
MAVEN_CENTRAL="${MAVEN_CENTRAL:-https://repo1.maven.org/maven2}"
APACHE_MIRRORS="${APACHE_MIRRORS:-https://dlcdn.apache.org https://archive.apache.org/dist}"

say() { printf '\n==> %s\n' "$*"; }
die() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

# --- 0. Java check (Tomcat 11 needs Java 17 or newer) ---------------------
command -v java >/dev/null 2>&1 || die "java not found. Open a new Terminal so SDKMAN loads, then run 'java -version'."
java_version=$(java -XshowSettings:properties -version 2>&1 | awk -F'= ' '/java.specification.version/ {print $2; exit}')
java_major=${java_version%%.*}
[ "${java_major:-0}" -ge 17 ] || die "Tomcat 11 needs Java 17 or newer. 'java' here is version $java_version."
say "Java $java_version found at $(command -v java)"

mkdir -p "$SERVERS_DIR" "$COURSE_DIR/reference" "$JARS_DIR"

# --- 1. Tomcat ------------------------------------------------------------
TOMCAT_HOME="$SERVERS_DIR/apache-tomcat-$TOMCAT_VERSION"
if [ -d "$TOMCAT_HOME" ]; then
  say "Tomcat $TOMCAT_VERSION is already at $TOMCAT_HOME"
else
  say "Downloading Tomcat $TOMCAT_VERSION"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  file="apache-tomcat-$TOMCAT_VERSION.tar.gz"
  path="tomcat/tomcat-11/v$TOMCAT_VERSION/bin"
  got=""
  for base in $APACHE_MIRRORS; do
    if curl -fsSL -o "$tmp/$file" "$base/$path/$file" \
       && curl -fsSL -o "$tmp/$file.sha512" "$base/$path/$file.sha512"; then
      got="$base"; break
    fi
  done
  [ -n "$got" ] || die "Could not download Tomcat $TOMCAT_VERSION. Check your internet."
  (cd "$tmp" && shasum -a 512 -c "$file.sha512") || die "Tomcat checksum did not match. Not installing."
  tar -xzf "$tmp/$file" -C "$SERVERS_DIR"
  echo "Installed to $TOMCAT_HOME"
fi
chmod +x "$TOMCAT_HOME"/bin/*.sh

# --- 2. Jars --------------------------------------------------------------
say "Getting jars into $JARS_DIR"
fetch_jar() {
  local group_path=$1 artifact=$2 version=$3
  local jar="$artifact-$version.jar"
  local url="$MAVEN_CENTRAL/$group_path/$artifact/$version/$jar"
  if [ -f "$JARS_DIR/$jar" ]; then echo "  already have $jar"; return; fi
  curl -fsSL -o "$JARS_DIR/$jar.part" "$url" || die "Could not download $jar"
  local expected actual
  expected=$(curl -fsSL "$url.sha1" | awk '{print $1}')
  actual=$(shasum -a 1 "$JARS_DIR/$jar.part" | awk '{print $1}')
  if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then
    rm -f "$JARS_DIR/$jar.part"; die "Checksum did not match for $jar"
  fi
  mv "$JARS_DIR/$jar.part" "$JARS_DIR/$jar"
  echo "  downloaded $jar (checksum ok)"
}
fetch_jar jakarta/servlet/jsp/jstl jakarta.servlet.jsp.jstl-api "$JSTL_API_VERSION"
fetch_jar org/glassfish/web        jakarta.servlet.jsp.jstl     "$JSTL_IMPL_VERSION"
fetch_jar com/mysql                mysql-connector-j            "$MYSQL_J_VERSION"

# --- 3. Port 8080 ---------------------------------------------------------
if command -v lsof >/dev/null 2>&1 && lsof -nP -iTCP:8080 -sTCP:LISTEN >/dev/null 2>&1; then
  say "WARNING: something is already using port 8080 (Tomcat needs it):"
  lsof -nP -iTCP:8080 -sTCP:LISTEN
  echo "Stop it before starting Tomcat. A Spring Boot app or another Tomcat is the usual cause."
fi

# --- Done -----------------------------------------------------------------
say "Done"
cat <<EOF

  Tomcat:      $TOMCAT_HOME
  Jars:        $JARS_DIR
  Course zips: put them in $COURSE_DIR/reference

Quick test (same as lecture 10):
  $TOMCAT_HOME/bin/startup.sh
  open http://localhost:8080
  $TOMCAT_HOME/bin/shutdown.sh

Next: SETUP.md, step 3.
EOF
