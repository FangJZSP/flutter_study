import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_study/streamUse/widgets/signalLamp.dart';

import 'model/signalState.dart';

void main() {
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final StreamController<SignalState> streamController = StreamController();
  SignalState _signalState = SignalState(counter: 10, type: SignalType.denial);

  bool hasError = false;

  void renderError() {
    hasError = true;
    setState(() {});
  }

  void fixError() {
    hasError = false;
  }

  @override
  void initState() {
    super.initState();
    streamController.stream.listen(
      emit,
      onError: (err) async {
        print(err);
        renderError();
        await Future.delayed(const Duration(seconds: 3));
        fixError();
        emit(_signalState.next());
      },
      // 如果 cancelOnError = true ，在监听到异常之后，就会取消监听 stream ，也就是说之后控制器添加的元素就不会触发监听了
      cancelOnError: false,
    );
    streamController.add(_signalState);
  }

  @override
  void dispose() {
    super.dispose();
    streamController.close();
  }

  void emit(SignalState state) async {
    _signalState = state;
    setState(() {});
    await Future.delayed(const Duration(seconds: 1));
    SignalState nextState = state.next();
    if (nextState.counter == 7 && nextState.type == SignalType.denial) {
      streamController.addError(Exception('Error Signal State'));
    } else {
      streamController.add(nextState);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(builder: (context, child) {
      return Scaffold(
        body: Center(
            child: !hasError
                ? SignalLamp(state: _signalState)
                : const Text('Error Signal State')),
      );
    });
  }
}
