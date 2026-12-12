#! /bin/bash

set -e


./gradlew testClasses assemble

# shellcheck disable=SC2086 # the variable holds Gradle options, which are split into words
./gradlew "${DATABASE?}${MODE?}ComposeDown"
# shellcheck disable=SC2086 # the variable holds Gradle options, which are split into words
./gradlew "${DATABASE?}${MODE?}ComposeUp"

./gradlew build

# shellcheck disable=SC2086 # the variable holds Gradle options, which are split into words
./gradlew "${DATABASE?}${MODE?}ComposeDown"
