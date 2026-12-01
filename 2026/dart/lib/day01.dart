import 'package:advent_of_code_2026/utils.dart';

// TBD
void main() async {
  final List<String> input = await getInputForDay(1);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

int partOne(List<String> input) => countByIds(input)
    .takeBy(3, compareByValueDesc)
    .fold(1, (total, topId) => total * int.parse(topId.key));

int partTwo(List<String> input) => countByIds(input)
    .takeBy(3, compareByValueAsc)
    .fold(1, (total, topId) => total * int.parse(topId.key));

int compareByValueDesc(MapEntry<String, int> a, MapEntry<String, int> b) =>
    b.value.compareTo(a.value);

int compareByValueAsc(MapEntry<String, int> a, MapEntry<String, int> b) =>
    a.value.compareTo(b.value);

Map<String, int> countByIds(List<String> input) => input.fold({}, (acc, id) {
      acc.update(id, (count) => count + 1, ifAbsent: () => 1);
      return acc;
    });

extension Take on Map<String, int> {
  Iterable<MapEntry<String, int>> takeBy(int count,
          [int Function(MapEntry<String, int>, MapEntry<String, int>)?
              compare]) =>
      (this.entries.toList()..sort(compare)).take(count);
}
