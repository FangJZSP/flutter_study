class TestF {
  static String? good;

  static void init(String good) {
    good = good;
  }
}

void main() {
  TestF.init("nihao");

  print(TestF.good);
}
