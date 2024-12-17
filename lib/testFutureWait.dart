void main() async {
  print('程序开始');
  int result1 = 0;
  int result2 = 0;

  Future<int> fetchData1() async {
    await Future.delayed(Duration(seconds: 2));
    print("fetchData1 完成");
    return 100;
  }

  Future<int> fetchData2() async {
    await Future.delayed(Duration(seconds: 3));
    print("fetchData2 完成");
    return 200;
  }

  print('开始执行 Future.wait!');
  await Future.wait([
    fetchData1().then((value) {
      print('为 result1 赋值');
      result1 = value;
    }),
    fetchData2().then((value) {
      print('为 result2 赋值');
      result2 = value;
    }),
  ]);
  print('Future.wait 完成');
  print('result1: $result1, result2: $result2');
  print('程序结束');
}
