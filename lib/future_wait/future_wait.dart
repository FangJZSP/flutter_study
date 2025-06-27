void main() async {
  DateTime start = DateTime.now();
  await Future.wait([delayedNumber(), delayedString(), delayedMap()]);
  print(DateTime.now().difference(start).inSeconds);
}

Future<int> delayedNumber() async {
  await Future.delayed(const Duration(seconds: 3));
  return 2;
}

Future<String> delayedString() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'result';
}

Future<Map> delayedMap() async {
  await Future.delayed(const Duration(seconds: 1));
  return {'map': 'map'};
}
