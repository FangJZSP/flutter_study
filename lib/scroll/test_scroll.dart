// import 'package:flutter/material.dart';
// import 'package:scrollview_observer/scrollview_observer.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: ScrollDemo(),
//     );
//   }
// }
//
// class ScrollDemo extends StatefulWidget {
//   @override
//   State<ScrollDemo> createState() => _ScrollDemoState();
// }
//
// class _ScrollDemoState extends State<ScrollDemo> {
//   // 创建 ScrollController
//   late ScrollController _scrollController;
//   // 创建 ListObserverController
//   late ListObserverController _observerController;
//   // 当前可见的第一个item的index
//   int _firstVisibleIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _scrollController = ScrollController();
//     // 初始化 observer controller
//     _observerController = ListObserverController(
//       onObserve: (result) {
//         // 获取当前可见的第一个item的index
//         setState(() {
//           _firstVisibleIndex = result.firstVisibleIndex;
//         });
//       },
//     );
//   }
//
//   @override
//   void dispose() {
//     _scrollController.dispose();
//     _observerController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('ScrollView Observer Demo'),
//       ),
//       body: Column(
//         children: [
//           // 显示当前可见的第一个item的index
//           Container(
//             padding: EdgeInsets.all(16),
//             child: Text('First visible index: $_firstVisibleIndex'),
//           ),
//           Expanded(
//             child: ListViewObserver(
//               controller: _observerController,
//               child: ListView.builder(
//                 controller: _scrollController,
//                 itemCount: 100,
//                 itemBuilder: (context, index) {
//                   return Container(
//                     height: 80,
//                     margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.blue[100],
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     alignment: Alignment.center,
//                     child: Text(
//                       'Item $index',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//       // 添加一个回到顶部的按钮
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           _scrollController.animateTo(
//             0,
//             duration: Duration(milliseconds: 500),
//             curve: Curves.easeInOut,
//           );
//         },
//         child: Icon(Icons.arrow_upward),
//       ),
//     );
//   }
// }
