Future<void> main() async {
  bool condition = getCondition();
  int result = 0;

  if (condition) {
    result = await sum();
  } else {
    result = 10;
  }
  print('over $result');
}

Future<int> sum() async {
  await Future.delayed(const Duration(seconds: 3));
  return 100;
}

bool getCondition() {
  // return false;
  return true;
}
