import 'dart:isolate';

void main() {
  isolate1DoSomeThing();
}

void isolate1DoSomeThing() async {
  // 1. 当前Isolate创建一个ReceivePort对象，并获得对应的SendPort对象；
  var receivePort = ReceivePort();
  var sendPort = receivePort.sendPort;

  // 2. 创建一个新的Isolate，并实现新Isolate要执行的异步任务。
  // 同时，将当前Isolate的SendPort对象传递给新的Isolate，以便新Isolate使用这个SendPort对象向原来的Isolate发送事件

  // 调用Isolate.spawn创建一个新的Isolate，这是一个异步操作，因此使用await等待执行完毕
  // 函数签名: static Future<FlutterIsolate> spawn<T>(void entryPoint(T message), T message) async{...}
  Isolate? anotherIsolate =
      await Isolate.spawn<SendPort>(otherIsolateInit, sendPort);

  // 3. 调用当前Isolate#receivePort的listen方法监听新的Isolate传递过来的数据。Isolate之间什么数据类型(T)都可以传递，不必做任何标记
  receivePort.listen((date) {
    print('Isolate 1 接受消息：data = $date');
    // 4. 消息传递完毕，关闭新创建的Isolate。
    anotherIsolate?.kill(priority: Isolate.immediate);
    anotherIsolate = null;
    receivePort.close();
  });
}

// 新Isolate要执行的异步任务
// 即调用当前Isolate的sendPort向其receivePort发送消息
void otherIsolateInit(SendPort sendPort) async {
  print('Other Thread!');
  sendPort.send('BB');
}
