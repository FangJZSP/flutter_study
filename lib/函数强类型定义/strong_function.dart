void main() {
  // 习惯问题，匿名函数，参数显示定义类型
  doSomething(1, false, 'dsds', d1: 1.0, f1: (int n2, bool b2) {
    print(n2.toString());
    print(b2);
  });
}

void doSomething(int num1, bool b1, String s1,
    {required double d1, Function(int, bool)? f1}) {
  // 回调函数，可以将函数内的数据传递到函数外
  f1?.call(1, false);
}
