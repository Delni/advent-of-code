import 'package:advent_of_code_2026/day05.dart';
import 'package:test/test.dart';

void main() {
  final testInput = <String>["[9] [*9] [/2] [1->9] [oct] [bksp]"];

  test("buttons", () {
    final fancyMicrowave = FancyMicrowave.parse(testInput.first);
    expect(fancyMicrowave.buttons.length, equals(6));
    expect(fancyMicrowave.buttons[0] is AppendButton, isTrue);
    expect(fancyMicrowave.buttons[1] is MultiplyButton, isTrue);
    expect(fancyMicrowave.buttons[2] is DivideButton, isTrue);
    expect(fancyMicrowave.buttons[3] is ReplaceButton, isTrue);
    expect(fancyMicrowave.buttons[4] is OctButton, isTrue);
    expect(fancyMicrowave.buttons[5] is BackspaceButton, isTrue);
  });

  test("buttons result", () {
    final fancyMicrowave = FancyMicrowave.parse(testInput.first);
    expect(
        fancyMicrowave.allPossibleDisplays(3),
        equals({
          0,
          1,
          2,
          4,
          5,
          8,
          9,
          11,
          13,
          36,
          40,
          49,
          81,
          89,
          99,
          119,
          121,
          143,
          729,
          819,
          891,
          999,
        }));
  });
  test("part one", () {
    expect(partOne(testInput), equals(4268));
  });

  test("part two", () {
    expect(partTwo(testInput), equals(35332647));
  });
}
