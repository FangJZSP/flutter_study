mixin A {
  void doA() {
    print('A mixin do');
  }
}

mixin B on A {
  @override
  void doA() {
    print('B mixin do');
    super.doA();
  }
}

class C with A, B {}

// 错误
// class D with B, A {}

void main() {
  C c = C();
  c.doA();
}
