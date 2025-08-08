import 'dart:async';

Future<void> main() async {
  print(1);

  var value = await getNum();

  // 有 await
  // 1 2 3 4
  // 无 await
  // 1 3 4 2
  Future.delayed(Duration(seconds: 2), () => {print(2)});

  print(value);

  print(4);
}

Future<int> getNum() async {
  await Future.delayed(Duration(seconds: 1));
  return 3;
}
