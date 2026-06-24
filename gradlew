#!/usr/bin/env sh

# Lightweight Gradle launcher for GitHub Actions.
# The workflow installs Gradle 8.10.2 via gradle/actions/setup-gradle before this file is executed.

APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P) || exit 1
CLASSPATH="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

if [ ! -f "$CLASSPATH" ]; then
  echo "gradle-wrapper.jar not found at: $CLASSPATH" >&2
  exit 1
fi

exec java -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
