import 'dart:async';

Future<void> main() async {
  int a = 1;

  int b = -1;

  bool result1 = await calculatedNum(a);

  Completer<bool> completer = Completer();
  Future.delayed(const Duration(seconds: 2), () {
    b += 1;
    if (b > 0) {
      completer.complete(true);
    } else {
      completer.complete(false);
    }
    return false;
  });

  await completer.future;

  print(result1);
  // print(result2);
}

Future<bool> calculatedNum(int number) async {
  Completer<bool> completer = Completer();
  await Future.delayed(const Duration(seconds: 2), () {
    number += 1;
    if (number > 0) {
      completer.complete(true);
    } else {
      completer.complete(false);
    }
  });

  return completer.future;
}
