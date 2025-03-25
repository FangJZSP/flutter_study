import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

void main() {
  Map<int, RxString> map = {1: 'dsd'.obs, 2: 'dsds'.obs, 3: 'dsdss'.obs};

  map[4]?.value = 'dsds';

  print(map.toString());

  runApp(Container());
}
