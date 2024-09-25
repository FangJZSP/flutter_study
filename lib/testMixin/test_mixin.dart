// mixin多继承

mixin A {
  void initInstances() {
    _instance = this;
  }

  static A? get instance => _instance;
  static A? _instance;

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

  // mixin通过被with的类的实例化 而 实现单例
  c.initInstances();

  A? a = A.instance;

  a?.doA();
}
