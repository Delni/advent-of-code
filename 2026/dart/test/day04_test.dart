import 'package:advent_of_code_2026/day04.dart';
import 'package:test/test.dart';

void main() {

  test("part one", () {
    expect(toInstructions("rgbrgbrgbr"), equals("rgb".length));
    expect(toInstructions("?rv"), equals("vr".length));
    expect(toInstructions("o??v???y"), equals("ovyvo".length));
    expect(toInstructions("??b?????"), equals("b".length));
  });
}
