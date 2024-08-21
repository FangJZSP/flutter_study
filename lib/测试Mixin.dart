abstract class DoSth {
  void did() {}
}

class Eat extends DoSth with EatMixin {
  @override
  void eat() {
    // TODO: implement eat
  }

  @override
  void checkEat() {
    // TODO: implement checkEat
  }
}

mixin EatMixin on DoSth {
  void eat();

  void checkEat();
}
