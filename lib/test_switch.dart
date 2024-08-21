class Singleton {
  static Singleton? _instance;

  static get instance {
    _instance ??= Singleton._internal();

    return _instance;
  }

  Singleton._internal();
}

//获取
final singleton = Singleton.instance;

void main() {
  //获取
  test();
}

void test() {
  var index = 1;
  print("开始");

  while (index >= 0 && index < 4) {
    switch (index) {
      case 1:
        index++;
        continue;
      case 2:
        index++;
        continue;
      case 3:
        index++;
        continue;
      case 4:
        break;
      default:
        break;
    }
  }
  print("结束");
}
