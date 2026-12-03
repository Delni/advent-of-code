import 'package:advent_of_code_2026/day02.dart';
import 'package:test/test.dart';

void main() {
  final testInput = <String>['obbvb'];

  test("part one", () {
    expect(partOne(['obbvb']), equals(16));
    expect(partOne(['roygbv']), equals(11));
    expect(partOne(['vbgyor']), equals(30));
    expect(partOne(['vvvvvv']), equals(35));
  });

  test("part two", () {
    var robot = new Robot('rybryb');
    robot.reorder();
    expect(robot.program, equals('rrbbyy'));
    expect(robot.parseProgram(), equals(32));

    robot = new Robot('vrvbvg');
    robot.reorder();
    expect(robot.program, equals('rvvvbg'));
    expect(robot.parseProgram(), equals(33));

    robot = new Robot('groovyyoyo');
    expect(robot.reorder().parseProgram(), equals(55));

    robot = new Robot('roygbvroygbvroygbv');
    expect(robot.reorder().parseProgram(), equals(103));
  });
}
