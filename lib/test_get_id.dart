import 'dart:async';

class AManager {
  static AManager get instance => _getInstance();
  static AManager? _instance;

  AManager._();

  static AManager _getInstance() {
    var obj = _instance ?? AManager._();
    _instance ??= obj;
    return obj;
  }

  String? _adjustId;

  void bind({required String id}) {
    _adjustId = id;
  }
}

class BManager {
  static BManager get instance => _getInstance();
  static BManager? _instance;

  BManager._();

  String? _id;

  static BManager _getInstance() {
    var obj = _instance ?? BManager._();
    _instance ??= obj;
    return obj;
  }

  Future<String?> getAdjustId() async {
    return await getAdid();
  }

  Future<String?> getAdid() async {
    if (_id != null) {
      return _id;
    } else {
      await Future.delayed(Duration(seconds: 5));
      _id = "nihao";
      return _id;
    }
  }
}

void main() async {
  print(DateTime.now().millisecondsSinceEpoch);
  AManager.instance.bind(id: await BManager.instance.getAdjustId() ?? '');
  print(DateTime.now().millisecondsSinceEpoch);
  var i = await BManager.instance.getAdjustId();
  print(DateTime.now().millisecondsSinceEpoch);
  print(i);
}
