import 'dart:async';

void main() {
  // A E C D B
  print('A');

  Future(() => print('B')); // 事件任务
  Future.microtask(() => print('C')); // 微任务
  scheduleMicrotask(() => print('D')); // 微任务

  print('E');
}
