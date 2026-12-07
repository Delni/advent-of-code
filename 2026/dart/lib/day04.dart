import 'package:advent_of_code_2026/utils.dart';

const colors = ["r", "g", "b", "o", "v", "y"];
const unknown = "?";
// Perilous Pier
void main() async {
  final List<String> input = await getInputForDay(4);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

int partOne(List<String> input) => input.map(toInstructions).sum().toInt();

int partTwo(List<String> input) => toInstructions(input.join());

int toInstructions(String barcode) {
  List<String> pattern= [];
  for(var n=1; n<=barcode.length; n++) {
    // Reset pattern
    pattern = List.filled(n, "");
    var conflict = false;

    for(var i=0; i<barcode.length; i++) {
      final color = barcode[i];
      if(color == unknown) continue;
      if( pattern[i%n] == "") {
        pattern[i%n] = color;
        continue;
      }
      if( pattern[i%n] != color) {
        conflict = true;
        break;
      } 
    }
    if(!conflict) {
      break;
    }
  }
  return pattern.length;
}