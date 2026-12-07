import 'dart:math';

import 'package:advent_of_code_2026/day03.dart';
import 'package:test/test.dart';

void main() {
  final testOneSquare = <String>[
    "#...#",
    ".....",
    ".....",
    ".....",
    "#...#",
  ];

  final testOneMessySquare = <String>[
    "#.###",
    ".##.#",
    "##.##",
    ".#.#.",
    ".##.#"
  ];

  final testTwoSquares = <String>[
    "#...#",
    ".....",
    "..#.#",
    ".....",
    "#.#.#",
  ];

  final testFullSquares = <String>[
    "#####",
    "#####",
    "#####",
    "#####",
    "#####",
  ];

  test("part one", () {
    expect(partOne(testOneSquare), equals(1));
    expect(partOne(testOneMessySquare), equals(1));
    expect(partOne(testTwoSquares), equals(2));
    expect(partOne(testFullSquares), equals(30));
  });

  test("mapToCoords", () {
    expect(
      mapToCoords(testOneSquare),
      equals([
        Point(0, 0),
        Point(4, 0),
        Point(0, 4),
        Point(4, 4),
      ]),
    );
  });

  test("part two", () {
    expect(
      partTwo([
        ".#...",
        "....#",
        ".....",
        "#....",
        "...#.",
      ]),
      equals(1),
    );

    expect(
      partTwo([
        "#..#..#",
        ".......",
        ".......",
        "#..#..#",
        ".......",
        ".......",
        "#..#..#",
      ]),
      equals(6),
    );

    expect(
      partTwo([
        '#.###',
        '.##.#',
        '##.##',
        '.#.#.',
        '.##.#',
      ]),
      equals(5),
    );

    expect(
      partTwo([
        '#######',
        '#######',
        '#######',
        '#######',
        '#######',
        '#######',
        '#######',
      ]),
      equals(196),
    );
  });
}
