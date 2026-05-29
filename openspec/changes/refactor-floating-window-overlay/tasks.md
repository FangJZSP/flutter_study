## 1. Overlay 控制器

- [x] 1.1 新增 `hero_video_floating_overlay.dart`：封装 `OverlayEntry` 的 show / hide / dispose / markNeedsBuild
- [x] 1.2 使用 `MediaQuery` 计算全屏安全区域内的拖动边界

## 2. 悬浮窗 UI 重构

- [x] 2.1 重构 `hero_video_floating_player.dart`：提取 overlay 内使用的纯 UI（拖动、关闭、Hero 视频、点击进详情）
- [x] 2.2 移除对页面 `stackSize` 参数的依赖，改为 overlay 内自行获取屏幕尺寸

## 3. 中间页改造

- [x] 3.1 移除 `hero_video_middle_page.dart` body 中的 `Stack` + `HeroVideoFloatingPlayer` 分支
- [x] 3.2 进入小窗模式时调用 overlay.show；关闭/重开时 hide/show
- [x] 3.3 在 `dispose` 中确保 overlay entry 被 remove

## 4. 文档与验证

- [x] 4.1 更新模块注释：说明小窗通过 Overlay 插入，与页面 body 布局解耦
- [x] 4.2 验证：小窗拖动、关闭、重开、Hero 进详情、pop 返回行为不变
- [x] 4.3 `flutter analyze lib/hero_video/` 无新增 error
