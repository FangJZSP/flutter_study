import 'package:flutter/material.dart';
import 'package:ns_danmaku/danmaku_controller.dart';
import 'package:ns_danmaku/danmaku_view.dart';
import 'package:ns_danmaku/models/danmaku_item.dart';
import 'package:ns_danmaku/models/danmaku_option.dart';

void main() {
  runApp(const MaterialApp(
    home: DanmakuPage(),
  ));
}

class DanmakuPage extends StatefulWidget {
  const DanmakuPage({super.key});

  @override
  State<DanmakuPage> createState() => _DanmakuPageState();
}

class _DanmakuPageState extends State<DanmakuPage> {
  late DanmakuController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            //Your container, such as a player
            Center(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.cyan,
              ),
            ),
            // Danmaku
            DanmakuView(
              createdController: (e) {
                _controller = e;
              },
              option: DanmakuOption(),
            ),
            Positioned(
                left: 0,
                bottom: 100,
                child: GestureDetector(
                  onTap: () {
                    _controller.running;
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.white,
                  ),
                )),
            Positioned(
                right: 0,
                bottom: 100,
                child: GestureDetector(
                  onTap: () {
                    _controller.onAddItems([
                      DanmakuItem(
                        'nihao',
                        time: 100,
                      )
                    ]);
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.black,
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
