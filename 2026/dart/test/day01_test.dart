import 'package:advent_of_code_2026/day01.dart';
import 'package:test/test.dart';

void main() {
  final testInput = <String>[
    '57',
    '57',
    '55',
    '57',
    '76',
    '78',
    '57',
    '45',
    '43',
    '78',
    '43',
    '76',
    '43',
    '78',
    '57',
    '45',
    '57',
    '76',
    '43',
    '43',
    '76',
  ];

  test("part one", () {
    var byIds = {
      '57': 6,
      '55': 1,
      '76': 4,
      '78': 3,
      '45': 2,
      '43': 5,
    };
    expect(countByIds(testInput), equals(byIds));
    expect(partOne(testInput), equals(186276));
  });

  test("part two", () {
    expect(partTwo(testInput), equals(193050));
  });
}
