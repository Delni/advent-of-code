#!/usr/bin/env bash
# Scaffold a Kotlin day: source, test, registration in main.kt, input, README title.
# Usage: scaffolders/kotlin.sh <year> <day>
# Env:   AOC_SESSION  session cookie (optional; without it, input and title are skipped)
#        AOC_SESSION may also live in a gitignored .env at the repo root.
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
aoc_parse_args "$0" "$@"

MODULE_DIR="$YEAR/kotlin"
MAIN_DIR="$MODULE_DIR/src/main/kotlin"
TEST_DIR="$MODULE_DIR/src/test/kotlin/days"
SRC="$MAIN_DIR/days/Day$DAY.kt"
TEST="$TEST_DIR/Day${DAY}Test.kt"
INPUT="$YEAR/resources/day$DAY_PAD.txt"

echo "🎄 Kotlin scaffold: $YEAR day $DAY"

aoc_fetch_title

# Module (first day of the year only)
if [[ ! -d "$MODULE_DIR" ]]; then
  mkdir -p "$MAIN_DIR/days" "$TEST_DIR"
  cat > "$MODULE_DIR/build.gradle.kts" <<'EOF'
plugins {
    id("org.jetbrains.kotlin.jvm") version "1.8.0-Beta"
    application
}

application {
    mainClass.set("MainKt")
}

tasks.named<JavaExec>("run") {
    workingDir = rootProject.projectDir
}

dependencies {
    implementation(project(":tools"))
    testImplementation(kotlin("test"))
}

tasks.test {
    useJUnitPlatform()
}
EOF
  cat > "$MAIN_DIR/main.kt" <<'EOF'
import days.*

fun main() {
    listOf(
    ).forEach(AbstractDay<out Any>::run)
}
EOF
  created "$MODULE_DIR (new module)"
  if ! grep -q "\"$YEAR:kotlin\"" settings.gradle.kts; then
    perl -0pi -e 's/,?\s*\)\s*\z/,\n    "'"$YEAR"':kotlin"\n)\n/' settings.gradle.kts
    created "settings.gradle.kts include \"$YEAR:kotlin\""
  fi
fi
mkdir -p "$MAIN_DIR/days" "$TEST_DIR" "$YEAR/resources"

# Day source
if [[ -f "$SRC" ]]; then
  skipped "$SRC"
else
  cat > "$SRC" <<EOF
package days

import AbstractDay

class Day$DAY : AbstractDay<Int>("$DAY_PAD", $YEAR, "$TITLE") {
    override fun part1(input: List<String>): Int = TODO()

    override fun part2(input: List<String>): Int = TODO()
}
EOF
  created "$SRC"
fi

# Day test
if [[ -f "$TEST" ]]; then
  skipped "$TEST"
else
  cat > "$TEST" <<EOF
package days

import org.junit.jupiter.api.Test
import kotlin.test.expect

internal class Day${DAY}Test {
    private val testInput: List<String> = listOf(
    )

    @Test
    fun \`part 1 should return TODO on test input\`() = expect(0) {
        Day$DAY().part1(testInput)
    }

    @Test
    fun \`part 2 should return TODO on test input\`() = expect(0) {
        Day$DAY().part2(testInput)
    }
}
EOF
  created "$TEST"
fi

# Registration in main.kt
if grep -q "Day$DAY()," "$MAIN_DIR/main.kt"; then
  skipped "main.kt registration"
else
  perl -0pi -e 's/(\n\s*\)\.forEach)/\n        Day'"$DAY"'(),$1/' "$MAIN_DIR/main.kt"
  created "main.kt registration"
fi

aoc_download_input "$INPUT"
aoc_update_readmes kotlin

echo "Next: ./gradlew :$YEAR:kotlin:test   |   ./gradlew :$YEAR:kotlin:run"
