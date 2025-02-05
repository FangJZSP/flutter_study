import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';

class TestTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({required this.title});

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          buildSwiper(),
          buildTools(),
          buildInfoCard(),
        ],
      ),
    );
  }

  Widget buildSwiper() {
    return Container(
      height: 300,
      child: Swiper(
        itemBuilder: (BuildContext context, int index) {
          // 根据索引返回不同颜色的页面
          switch (index) {
            case 0:
              return Container(color: Colors.purple); // 紫色页面
            case 1:
              return Container(color: Colors.blue); // 蓝色页面
            case 2:
              return Container(color: Colors.red); // 红色页面
            default:
              return Container();
          }
        },
        itemCount: 3,
        pagination: SwiperPagination(
          builder: SwiperPagination.dots,
          alignment: Alignment.topRight, // 对齐方式设置为右下角
          margin: EdgeInsets.only(right: 10, top: 10), // 设置右下角的边距
        ),
        onTap: (index) {
          print("on tap index $index");
        },
        // control: SwiperControl(),  // 移除左右翻页的图标
      ),
    );
  }

  Widget buildInfoCard() {
    return Positioned(
      bottom: -50,
      child: Container(
        height: 100, // 调整卡片高度
        width: 300,
        child: Card(
          elevation: 8,
          child: Container(
            height: 100,
            color: Colors.red,
            alignment: Alignment.center,
            child: Text(
              '测试',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTools() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.0), // 左右锁进20
      height: 200,
      child: PageView.builder(
        itemCount: (tools.length + 3) ~/ 8, // 计算总页数，每页8个元素
        itemBuilder: (context, pageIndex) {
          int startIndex = pageIndex * 8;
          int endIndex = (pageIndex + 1) * 8;
          List<Widget> items = tools
              .sublist(
                  startIndex, endIndex > tools.length ? tools.length : endIndex)
              .map((tool) {
            return GestureDetector(
              onTap: () {
                // 处理点击事件
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(tool.icon, size: 24.0), // 调整图标大小
                  SizedBox(height: 4.0),
                  Text(
                    tool.name,
                    style: TextStyle(fontSize: 12.0), // 调整文本大小
                  ),
                ],
              ),
            );
          }).toList();

          return GridView.count(
            crossAxisCount: 4,
            // 4 列
            crossAxisSpacing: 10.0,
            mainAxisSpacing: 10.0,
            childAspectRatio: 1,
            // 根据需求调整纵横比
            children: items,
          );
        },
      ),
    );
  }
}

// 示例数据
class Tool {
  final IconData icon;
  final String name;

  Tool(this.icon, this.name);
}

final List<Tool> tools = List.generate(
  10,
  (index) => Tool(Icons.ac_unit, '工具$index'),
);

void main() {
  runApp(MaterialApp(
    home: TestTab(),
  ));
}
