#!/usr/bin/env bash
# Scaffold a Dart day: lib/dayNN.dart, test/dayNN_test.dart, input, README title.
# Usage: scaffolders/dart.sh <year> <day>
# Env:   AOC_SESSION (see lib.sh)
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
aoc_parse_args "$0" "$@"

PKG_DIR="$YEAR/dart"
PKG="advent_of_code_$YEAR"
SRC="$PKG_DIR/lib/day$DAY_PAD.dart"
TEST="$PKG_DIR/test/day${DAY_PAD}_test.dart"
INPUT="$YEAR/resources/day$DAY_PAD.txt"

echo "🎄 Dart scaffold: $YEAR day $DAY"

aoc_fetch_title

if [[ ! -d "$PKG_DIR" ]]; then
  mkdir -p "$PKG_DIR/lib" "$PKG_DIR/test"
  cat > "$PKG_DIR/pubspec.yaml" <<EOF
name: $PKG
environment:
  sdk: '>=3.0.0 <4.0.0'
dependencies:
  path: ^1.8.0
dev_dependencies:
  test: ^1.24.9
EOF
  cat > "$PKG_DIR/lib/utils.dart" <<'EOF'
library utils;

import 'dart:io';

import "package:path/path.dart" show dirname, join;

const resourcePath = "../../resources";

Future<List<String>> getInputForDay(int day) async {
  final path = join(dirname(Platform.script.path), resourcePath, 'day${day.toString().padLeft(2, '0')}.txt');
  return File(path).readAsLines();
}

extension MathList on Iterable {
  num sum() => fold<num>(0, (p, e) => p + e);
}
EOF
  created "$PKG_DIR (new package)"
fi
mkdir -p "$PKG_DIR/lib" "$PKG_DIR/test" "$YEAR/resources"

if [[ -f "$SRC" ]]; then
  skipped "$SRC"
else
  cat > "$SRC" <<EOF
import 'package:$PKG/utils.dart';

// $TITLE
void main() async {
  final List<String> input = await getInputForDay($DAY);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

int partOne(List<String> input) => throw UnimplementedError();

int partTwo(List<String> input) => throw UnimplementedError();
EOF
  created "$SRC"
fi

if [[ -f "$TEST" ]]; then
  skipped "$TEST"
else
  cat > "$TEST" <<EOF
import 'package:$PKG/day$DAY_PAD.dart';
import 'package:test/test.dart';

void main() {
  final testInput = <String>[
  ];

  test("part one", () {
    expect(partOne(testInput), equals(0));
  });

  test("part two", () {
    expect(partTwo(testInput), equals(0));
  });
}
EOF
  created "$TEST"
fi

aoc_download_input "$INPUT"
aoc_update_readmes dart '## Install
You will need Dart to run this project. Please see [https://dart.dev/get-dart](https://dart.dev/get-dart) for more details on your platform.

## Run
```shell
cd dart
dart run lib/dayNN.dart
```'

echo "Next: (cd $PKG_DIR && dart pub get && dart test)   |   (cd $PKG_DIR && dart run lib/day$DAY_PAD.dart)"
