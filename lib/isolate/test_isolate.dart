import 'dart:isolate';

void main() async {
  ReceivePort receivePort = ReceivePort();
  Isolate isolate = await Isolate.spawn(worker, receivePort.sendPort);

  receivePort.listen((message) {
    print('1 Received result: $message');
  });

  await Future.delayed(Duration(seconds: 10));

  int result = await computeFactorial(10);
  receivePort.close();
  isolate.kill(priority: Isolate.immediate);
  print('Computed result: $result');
}

void worker(SendPort sendPort) {
  ReceivePort receivePort = ReceivePort();
  sendPort.send(receivePort.sendPort);

  receivePort.listen((message) {
    print('2 Received result: $message');
    int number = message as int;
    int result = computeFactorial(number);
    sendPort.send(result);
  });

  receivePort.sendPort.send(10);
}

int computeFactorial(int number) {
  if (number <= 0) {
    return 1;
  } else {
    return number * computeFactorial(number - 1);
  }
}
