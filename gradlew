#!/bin/sh
# Gradle wrapper script for Unix
APP_HOME=$(dirname "$(readlink -f "$0")" 2>/dev/null || dirname "$0")
GRADLE_USER_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
WRAPPER_JAR="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"
WRAPPER_PROPERTIES="$APP_HOME/gradle/wrapper/gradle-wrapper.properties"

# Download wrapper jar if missing
if [ ! -f "$WRAPPER_JAR" ]; then
    echo "Downloading Gradle wrapper..."
    mkdir -p "$APP_HOME/gradle/wrapper"
    curl -L -o "$WRAPPER_JAR" "https://github.com/gradle/gradle/raw/v8.14.2/gradle/wrapper/gradle-wrapper.jar" 2>/dev/null \
    || wget -O "$WRAPPER_JAR" "https://github.com/gradle/gradle/raw/v8.14.2/gradle/wrapper/gradle-wrapper.jar" 2>/dev/null
fi

exec java -jar "$WRAPPER_JAR" "$@"
