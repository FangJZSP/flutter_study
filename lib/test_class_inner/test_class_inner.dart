class UserManager {
  UserManager._();

  static UserManager get instance => _instance ??= UserManager._();
  static UserManager? _instance;

  UserState state = UserState();

  reset() {
    state = UserState();
  }
}

class UserState {
  Info info = Info('a', 'b');
}

class Info {
  String a = 'b';
  String b = 'c';

  Info(this.a, this.b);

  @override
  String toString() {
    return 'a:$a, b:$b';
  }
}

void main() {
  print(UserManager.instance.state.info.toString());

  UserManager.instance.state.info.a = '1';
  UserManager.instance.state.info.b = '2';

  print(UserManager.instance.state.info.toString());

  UserManager.instance.reset();

  print(UserManager.instance.state.info.toString());
}
