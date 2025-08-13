import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediaQuery 属性测试',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MediaQueryDemo(),
    );
  }
}

class MediaQueryDemo extends StatefulWidget {
  const MediaQueryDemo({super.key});

  @override
  State<MediaQueryDemo> createState() => _MediaQueryDemoState();
}

class _MediaQueryDemoState extends State<MediaQueryDemo> {
  // 添加键盘状态监听
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 获取MediaQuery对象
    final mediaQuery = MediaQuery.of(context);

    bool isKeyboardVisible = mediaQuery.viewInsets.bottom > 0;
    return MediaQuery(
      data: mediaQuery,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MediaQuery 属性测试'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection('屏幕尺寸相关', [
                _buildProperty('size', '${mediaQuery.size}'),
                _buildProperty('width', '${mediaQuery.size.width}'),
                _buildProperty('height', '${mediaQuery.size.height}'),
                _buildProperty(
                    'devicePixelRatio', '${mediaQuery.devicePixelRatio}'),
                // 设备显示区域的内边距，表示安全区域，如刘海屏、圆角等占用的空间
                _buildProperty('padding', '${mediaQuery.padding}'),
                // 被系统UI遮挡的部分，如键盘弹出时底部被遮挡的高度
                _buildProperty('viewInsets', '${mediaQuery.viewInsets}'),
                // 显示区域的内边距，不考虑键盘等临时UI的影响
                _buildProperty('viewPadding', '${mediaQuery.viewPadding}'),
                // 系统手势区域的内边距，如Android的返回手势区域、iOS的底部上滑手势区域
                _buildProperty(
                    'systemGestureInsets', '${mediaQuery.systemGestureInsets}'),
                // 键盘状态信息展示
                const SizedBox(height: 8),
                Card(
                  color: isKeyboardVisible
                      ? Colors.amber.shade100
                      : Colors.grey.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '键盘状态: ${isKeyboardVisible ? "可见" : "隐藏"}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            if (isKeyboardVisible)
                              GestureDetector(
                                child: const Icon(Icons.keyboard_hide),
                                onTap: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                              )
                          ],
                        ),
                        const SizedBox(height: 8),
                        const SizedBox(height: 8),
                        Text(
                            '可见高度 (size.height - viewInsets.bottom): ${(mediaQuery.size.height - mediaQuery.viewInsets.bottom).toStringAsFixed(1)}'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(
                    labelText: '测试键盘弹出',
                    hintText: '点击此处弹出键盘',
                    border: OutlineInputBorder(),
                  ),
                ),
              ]),
              _buildSection('方向相关', [
                _buildProperty('orientation', '${mediaQuery.orientation}'),
                _buildProperty('alwaysUse24HourFormat',
                    '${mediaQuery.alwaysUse24HourFormat}'),
              ]),
              _buildSection('辅助功能相关', [
                _buildProperty(
                    'textScaleFactor', '${mediaQuery.textScaleFactor}'),
                _buildProperty(
                    'platformBrightness', '${mediaQuery.platformBrightness}'),
                _buildProperty('highContrast', '${mediaQuery.highContrast}'),
                _buildProperty('boldText', '${mediaQuery.boldText}'),
                _buildProperty(
                    'disableAnimations', '${mediaQuery.disableAnimations}'),
                _buildProperty('invertColors', '${mediaQuery.invertColors}'),
                _buildProperty('accessibleNavigation',
                    '${mediaQuery.accessibleNavigation}'),
              ]),
              // 已将修改 MediaQuery 属性部分合并到屏幕尺寸相关部分
              _buildSection('其他属性', [
                _buildProperty(
                    'navigationMode', '${mediaQuery.navigationMode}'),
                _buildProperty(
                    'gestureSettings', '${mediaQuery.gestureSettings}'),
                _buildProperty(
                    'displayFeatures', '${mediaQuery.displayFeatures}'),
              ]),
              const SizedBox(height: 20),
              _buildOrientationDemo(mediaQuery),
              const SizedBox(height: 20),
              _buildSafeAreaDemo(mediaQuery),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProperty(String name, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildOrientationDemo(MediaQueryData mediaQuery) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '屏幕方向演示',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
                '当前方向: ${mediaQuery.orientation == Orientation.portrait ? "竖屏" : "横屏"}'),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 100,
              color: mediaQuery.orientation == Orientation.portrait
                  ? Colors.blue.shade200
                  : Colors.green.shade200,
              alignment: Alignment.center,
              child: Text(
                mediaQuery.orientation == Orientation.portrait
                    ? '竖屏模式 - 尝试旋转设备'
                    : '横屏模式 - 尝试旋转设备',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSafeAreaDemo(MediaQueryData mediaQuery) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SafeArea 演示',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('顶部安全区域: ${mediaQuery.padding.top}'),
            Text('底部安全区域: ${mediaQuery.padding.bottom}'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.red.shade200,
                    alignment: Alignment.center,
                    child: const Text('不使用 SafeArea'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.green.shade200,
                    alignment: Alignment.center,
                    child: const Text(
                      '在实际应用中使用 SafeArea 可以避免内容被刘海屏、底部导航栏等遮挡',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

// 已将修改 MediaQuery 属性部分合并到屏幕尺寸相关部分
}
