const int _kAllowMaxCount = 10;
const int _kWaitMaxCount = 3;
const int _kDenialMaxCount = 10;

enum SignalType {
  denial, // 拒绝 - 红灯
  allow, // 允许 - 绿灯
  wait, // 等待 - 黄灯
}

class SignalState {
  final int counter;
  final SignalType type;

  SignalState({
    required this.counter,
    required this.type,
  });

  SignalState next() {
    if (counter > 1) {
      return SignalState(type: type, counter: counter - 1);
    } else {
      switch (type) {
        case SignalType.allow:
          return SignalState(
              type: SignalType.denial, counter: _kDenialMaxCount);
        case SignalType.denial:
          return SignalState(type: SignalType.wait, counter: _kWaitMaxCount);
        case SignalType.wait:
          return SignalState(type: SignalType.allow, counter: _kAllowMaxCount);
      }
    }
  }
}
