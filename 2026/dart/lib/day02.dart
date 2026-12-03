import 'package:advent_of_code_2026/utils.dart';

// Fulminating Farmland
void main() async {
  final List<String> input = await getInputForDay(2);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

int partOne(List<String> input) => new Robot(input.first).parseProgram();

int partTwo(List<String> input) => new Robot(input.first).reorder().parseProgram();

class Robot {
  static const pattern = 'roygbv';
  String program;
  int position = 0;

  Robot(this.program);

  int parseProgram() {
    program.split('').forEach((nextWaypoint) {
      var dist = (pattern.substring(position % pattern.length) + pattern)
          .indexOf(nextWaypoint, 1);
      position += dist;
    });
    return position;
  }

  Robot reorder() {
    var newProgam = this.program.split('')
      ..sort((a, b) => (pattern + pattern)
          .indexOf(b, 1)
          .compareTo((pattern + pattern).indexOf(a, 1)));
    return this..program = newProgam.join('');
  }
}
