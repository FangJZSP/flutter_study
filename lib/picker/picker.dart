import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

import 'package:get/get.dart';

void main() {
  runApp(PickerApp());
}

class PickerApp extends StatelessWidget {
  const PickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TestTab(),
    );
  }
}

class TestTab extends StatefulWidget {
  @override
  _TestTabState createState() => _TestTabState();
}

class _TestTabState extends State<TestTab> {
  final List<int> years = List.generate(200, (index) => 1970 + index);
  final List<int> months = List.generate(12, (index) => index + 1);
  final List<int> hours = List.generate(24, (index) => index);
  final List<int> minutes = List.generate(60, (index) => index);

  int selectedYear = DateTime.now().year;
  int selectedMonth = DateTime.now().month;

  List<int> get days {
    return List.generate(DateUtils.getDaysInMonth(selectedYear, selectedMonth),
        (index) => index + 1);
  }

  @override
  void didUpdateWidget(covariant TestTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    days;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildPicker(years, "年", (index) {
                      setState(() {
                        selectedYear = years[index];
                        days;
                      });
                    }),
                    buildPicker(months, "月", (index) {
                      setState(() {
                        selectedMonth = months[index];
                        days;
                        print(days);
                      });
                    }),
                    buildPicker(days, "日", (index) {
                      print('Selected 日: ${days[index]}');
                      setState(() {
                        days;
                      });
                    }),
                    buildPicker(hours, "时", (index) {
                      print('Selected 时: ${hours[index]}');
                      setState(() {
                        days;
                      });
                    }),
                    buildPicker(minutes, "分", (index) {
                      print('Selected 分: ${minutes[index]}');
                      setState(() {
                        days;
                      });
                    }),
                  ],
                ),
              );
            },
          );
        },
        child: Text("Open BottomSheet"),
      ),
    );
  }

  Widget buildPicker(
      List<int> items, String label, ValueChanged<int> onSelectedItemChanged) {
    return Expanded(
      child: CupertinoPicker(
        key: ValueKey(label),
        itemExtent: 32.0,
        onSelectedItemChanged: onSelectedItemChanged,
        children:
            items.map((item) => Center(child: Text('$item $label'))).toList(),
      ),
    );
  }
}

// class TestTab extends StatelessWidget {
//   const TestTab({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('省市县三级联动'),
//         centerTitle: true,
//       ),
//       body: showPicker(context),
//       // CityPickerWidget(),
//     );
//   }
//
//   Widget showPicker(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         showModalBottomSheet(
//             context: context,
//             builder: (BuildContext context) {
//               return CityPickerWidget();
//             });
//       },
//       child: Container(
//         color: Colors.cyan,
//         width: 100,
//         height: 200,
//       ),
//     );
//   }
// }
//
// class CityPickerWidget extends StatefulWidget {
//   @override
//   _CityPickerWidgetState createState() => _CityPickerWidgetState();
// }
//
// class _CityPickerWidgetState extends State<CityPickerWidget> {
//   List data = [];
//   List province = [];
//   List city = [];
//   List area = [];
//
//   FixedExtentScrollController provinceController =
//       FixedExtentScrollController();
//   FixedExtentScrollController cityController = FixedExtentScrollController();
//   FixedExtentScrollController areaController = FixedExtentScrollController();
//
//   int provinceIndex = 0;
//   int cityIndex = 0;
//   int areaIndex = 0;
//
//   void _loadData() {
//     rootBundle.loadString('./resource/province.json').then((value) {
//       List jsonData = json.decode(value);
//       setState(() {
//         data = jsonData;
//         province = data;
//         city = data[provinceIndex]['children'];
//         area = data[provinceIndex]['children'][cityIndex]['children'];
//       });
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: <Widget>[
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: <Widget>[
//             TextButton(onPressed: () {}, child: Text('取消')),
//             TextButton(
//               onPressed: () {
//                 print(province[provinceIndex]);
//                 print(city[cityIndex]);
//                 print(area[areaIndex]);
//               },
//               child: Text('选择'),
//             ),
//           ],
//         ),
//         Expanded(
//           child: Row(
//             children: <Widget>[
//               Expanded(
//                 flex: 1,
//                 child: MyPicker(
//                   controller: provinceController,
//                   createWidgetList: () {
//                     return province.map((v) => Text(v['label'])).toList();
//                   },
//                   changed: (int index) {
//                     setState(() {
//                       provinceIndex = index;
//                       cityIndex = 0;
//                       areaIndex = 0;
//                       cityController.jumpToItem(0);
//                       areaController.jumpToItem(0);
//                       city = data[provinceIndex]['children'];
//                       area = city[cityIndex]['children'];
//                       print("here");
//                     });
//                   },
//                 ),
//               ),
//               Expanded(
//                 flex: 1,
//                 child: MyPicker(
//                   controller: cityController,
//                   createWidgetList: () {
//                     return city.map((v) => Text(v['label'])).toList();
//                   },
//                   changed: (int index) {
//                     setState(() {
//                       cityIndex = index;
//                       areaIndex = 0;
//                       areaController.jumpToItem(0);
//                       area = city[cityIndex]['children'];
//                     });
//                   },
//                 ),
//               ),
//               Expanded(
//                 flex: 1,
//                 child: MyPicker(
//                   controller: areaController,
//                   createWidgetList: () {
//                     return area.map((v) => Text(v['label'])).toList();
//                   },
//                   changed: (int index) {
//                     setState(() {
//                       areaIndex = index;
//                     });
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class MyPicker extends StatelessWidget {
//   final FixedExtentScrollController controller;
//   final List<Widget> Function() createWidgetList;
//   final ValueChanged<int> changed;
//
//   MyPicker(
//       {required this.controller,
//       required this.createWidgetList,
//       required this.changed});
//
//   @override
//   Widget build(BuildContext context) {
//     return CupertinoPicker(
//       scrollController: controller,
//       itemExtent: 40.0,
//       onSelectedItemChanged: changed,
//       children: createWidgetList(),
//     );
//   }
// }
