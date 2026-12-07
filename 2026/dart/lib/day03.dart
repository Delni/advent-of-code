import 'dart:math';

import 'package:advent_of_code_2026/utils.dart';

// Foggy Forest
void main() async {
  final List<String> input = await getInputForDay(3);
  print("--- PART ONE ---");
  print(partOne(input));
  print("--- PART TWO ---");
  print(partTwo(input));
}

const tree = '#';

int partOne(List<String> input) {
  final allTrees = mapToCoords(input);
  final pairs = toPairs(allTrees);
  var squareCount = 0;
  for(var pair in pairs) {
    if(pair.$1.y != pair.$2.y) continue;
    final dist = manhattanDistance(pair.$1, pair.$2);
    final otherPair = (Point(pair.$1.x, pair.$1.y + dist), Point(pair.$2.x, pair.$2.y + dist));
    if(allTrees.contains(otherPair.$1) && allTrees.contains(otherPair.$2)) {
      squareCount++;
    }
  }
  return squareCount;
}

int partTwo(List<String> input) {
  final allTrees = mapToCoords(input);
  final pairs = toPairs(allTrees);
  var squareCount = 0;
  for(var pair in pairs) {
    final dy = (pair.$2.y - pair.$1.y);
    final dx = (pair.$2.x - pair.$1.x);
    final otherPair = (Point(pair.$1.x -dy, pair.$1.y + dx), Point(pair.$2.x -dy, pair.$2.y +dx));
    if(allTrees.contains(otherPair.$1) && allTrees.contains(otherPair.$2)) {
      squareCount++;
    }
  }
  return (squareCount/2).ceil();
}

int manhattanDistance(Point<int> a, Point<int> b) {
  return (b.x - a.x).abs() + (b.y - a.y).abs();
}

List<Point<int>> mapToCoords(List<String> input) {
  var points = <Point<int>>[];
  for (var y = 0; y < input.length; y++) {
    if (!input[y].contains(tree)) {
      continue;
    }
    var line = input[y];
    for (int x = line.indexOf(tree); x >= 0; x = line.indexOf(tree, x + 1)) {
      points.add(Point(x, y));
    }
  }
  return points;
}

List<(Point<T>, Point<T>)> toPairs<T extends num>(List<Point<T>> points) {
  final pairs = <(Point<T>, Point<T>)>[];
  for(var i=0; i<points.length;i++) {
    for(var j=i+1;j<points.length;j++) {
      pairs.add((points[i], points[j]));
    }
  }
  return pairs;
}