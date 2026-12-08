import 'package:advent_of_code_2026/utils.dart';

// Rhythmic Factory
void main() async {
  final List<String> input = await getInputForDay(5);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

int partOne(List<String> input) =>
    FancyMicrowave.parse(input.first).allPossibleDisplays(3).sum().ceil();

int partTwo(List<String> input) => FancyMicrowave.parse(input.first).allPossibleDisplays().sum().ceil();

final appendRegex = RegExp(r"\[(\d)\]");
final multiplyRegex = RegExp(r"\[\*(\d)\]");
final divideRegex = RegExp(r"\[/(\d)\]");
final replaceRegex = RegExp(r"\[(\d)->(\d)\]");
final octRegex = RegExp(r"\[oct\]");
final backspaceRegex = RegExp(r"\[bksp\]");

class FancyMicrowave {
  List<Button> buttons = [];
  FancyMicrowave(this.buttons);

  static FancyMicrowave parse(String input) {
    final buttons = <Button>[];
    input.split(" ").forEach((element) {
      if (appendRegex.hasMatch(element)) {
        final matches = appendRegex.firstMatch(element)!;
        buttons.add(AppendButton(matches.group(1)!));
      } else if (multiplyRegex.hasMatch(element)) {
        var a = multiplyRegex.firstMatch(element)!.group(1)!;
        buttons.add(MultiplyButton(a));
      } else if (divideRegex.hasMatch(element)) {
        var a = divideRegex.firstMatch(element)!.group(1)!;
        buttons.add(DivideButton(a));
      } else if (replaceRegex.hasMatch(element)) {
        var match = replaceRegex.firstMatch(element)!;
        buttons.add(ReplaceButton(match.group(1)!, match.group(2)!));
      } else if (octRegex.hasMatch(element)) {
        buttons.add(OctButton(""));
      } else if (backspaceRegex.hasMatch(element)) {
        buttons.add(BackspaceButton(""));
      }
    });
    return FancyMicrowave(buttons);
  }

  Set<int> explore(int current, Set<int> visited, int? maxDepth, [int depth = 0]) {
    if (maxDepth != null && depth == maxDepth) {
      return {current};
    }
    Set<int> results = {current};
  
    for (var btn in buttons) {
      final next = int.parse(btn.execute(current.toString()));
      if (visited.add(next)) { // Si nouveau
        results.addAll(explore(next, visited, maxDepth, depth + 1));
      }
    }
    return results;
  }

  Set<int> allPossibleDisplays([int? maxDepth]) {
   return explore(0, {0}, maxDepth);
  }
}

abstract class Button {
  String A;
  String? B;

  Button(this.A, [this.B]);

  String execute(String value);
}

class AppendButton extends Button {
  AppendButton(String A, [String? B]) : super(A, B);

  @override
  String execute(String value) {
    var result = value + A;
    return result.length > 4 ? value : result;
  }
}

class MultiplyButton extends Button {
  MultiplyButton(String A, [String? B]) : super(A, B);

  @override
  String execute(String value) {
    var result = (int.parse(value) * int.parse(A)).toString();
    return result.length > 4 ? value : result;
  }
}

class DivideButton extends Button {
  DivideButton(String A, [String? B]) : super(A, B);

  @override
  String execute(String value) {
    var result = (int.parse(value) ~/ int.parse(A)).toString();
    return result.length > 4 ? value : result;
  }
}

class ReplaceButton extends Button {
  ReplaceButton(String A, String B) : super(A, B);

  @override
  String execute(String value) {
    return value.replaceAll(A, B ?? '');
  }
}

class OctButton extends Button {
  OctButton(String A, [String? B]) : super(A, B);

  @override
  String execute(String value) {
    var result = int.parse(value).toRadixString(8);
    return result.length > 4 ? value : result;
  }
}

class BackspaceButton extends Button {
  BackspaceButton(String A, [String? B]) : super(A, B);

  @override
  String execute(String value) {
    if (value.length == 1) {
      return '0';
    }
    return value.substring(0, value.length - 1);
  }
}
