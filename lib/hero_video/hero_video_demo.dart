/// Hero 视频转场 + 悬浮窗 Demo 入口。
///
/// 导航路径：**列表 → 中间页（可拖拽小窗）→ 详情（Hero 全屏）**
///
/// Hero 源码与三棵树分析：`docs/hero_three_trees_analysis.md`
///
/// 运行方式（二选一）：
///
/// 1. 独立入口（推荐，不改动现有 main.dart）：
///    ```bash
///    flutter run -t lib/hero_video/hero_video_main.dart
///    ```
///
/// 2. 临时修改 [main.dart] 的 home：
///    ```dart
///    import 'package:flutter_study/hero_video/hero_video_demo.dart';
///    // ...
///    home: const HeroVideoListPage(),
///    ```
///
/// 体验建议：
/// - 列表页点击视频进入中间页
/// - 中间页点击「小窗播放」，小窗通过 Overlay 浮在页面之上，可拖动并滚动列表
/// - 点击小窗或「进入详情全屏」观察 Hero 转场与播放连续性
library;

export 'hero_video_list_page.dart';
export 'hero_video_middle_page.dart';
