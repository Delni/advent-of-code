library utils;

import 'dart:io';

import "package:path/path.dart" show dirname, join;

const resourcePath = "../../resources";

Future<List<String>> getInputForDay(int day) async {
  final path = join(dirname(Platform.script.path), resourcePath, 'day${day.toString().padLeft(2, '0')}.txt');
  return File(path).readAsLines();
}

extension MathList on Iterable {
  num sum() => fold<num>(0, (p, e) => p + e);
}
