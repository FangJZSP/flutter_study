import 'dart:async';

int count = 0;

extension ThrottleExtension on Function {
  void Function() throttle([int milliseconds = 1000]) {
    bool isAllowed = true;
    Timer? throttleTimer;
    print('ThrottleExtension + ${++count}');
    return () {
      if (!isAllowed) return;
      isAllowed = false;
      this();
      throttleTimer?.cancel();
      throttleTimer = Timer(Duration(milliseconds: milliseconds), () {
        isAllowed = true;
      });
    };
  }
}

extension DebounceExtension on Function {
  void Function() debounce([int milliseconds = 500]) {
    Timer? debounceTimer;
    print('DebounceExtension + ${++count}');
    return () {
      if (debounceTimer?.isActive ?? false) debounceTimer?.cancel();
      debounceTimer = Timer(Duration(milliseconds: milliseconds), () {
        debounce(milliseconds);
      });
    };
  }
}
