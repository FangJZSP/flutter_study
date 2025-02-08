import 'package:flutter/material.dart';

typedef OnPageChanged = void Function(int pageIndex);

/// 堆叠效果的轮播图
class StackedItemCarousel extends StatefulWidget {
  /// 轮播图子项
  final List<Widget> _items;

  /// 初始展示第几个子项
  final int? initItemIndex;

  /// 是否限制堆叠数量
  final bool needStackMax;

  /// 左右/上下 各最多展示几个子项
  final double stackMaxCount;

  /// 每个子项的水平间距
  final double horizontalSpaceBetweenItems;

  final double noncentralScale;

  final double noncentralOpacity;

  /// 每个子项的垂直间距
  final double verticalSpaceBetweenItems;

  /// 页面滑动控制器
  final PageController _pageController;

  /// 页面切换回调函数
  final OnPageChanged? onPageChanged;

  final Clip? clipBehavior;

  final AlignmentGeometry alignment;

  final Widget Function(Widget widget)? decorateCenter;

  StackedItemCarousel({
    required List<Widget> items,
    super.key,
    this.initItemIndex = 0,
    this.needStackMax = true,
    this.stackMaxCount = 1,
    this.horizontalSpaceBetweenItems = 40.0,
    this.verticalSpaceBetweenItems = 0.0,
    this.noncentralScale = 0.8,
    this.noncentralOpacity = 0.7,
    this.alignment = Alignment.center,
    this.onPageChanged,
    this.clipBehavior,
    this.decorateCenter,
    PageController? pageController,
  })  : assert(items.isNotEmpty),
        _items = items,
        _pageController =
            pageController ?? PageController(initialPage: initItemIndex ?? 0);

  @override
  StackedItemCarouselState createState() => StackedItemCarouselState();
}

class StackedItemCarouselState extends State<StackedItemCarousel> {
  double pageValue = 0.0;

  @override
  void initState() {
    super.initState();
    pageValue = widget.initItemIndex?.toDouble() ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    widget._pageController.addListener(() {
      if (mounted) {
        setState(() {
          pageValue = widget._pageController.page ?? 0;
        });
      }
    });

    return Stack(
      alignment: widget.alignment,
      children: <Widget>[
        _stackedItems(),
        PageView.builder(
          scrollDirection: Axis.horizontal,
          controller: widget._pageController,
          itemCount: widget._items.length,
          onPageChanged: widget.onPageChanged,
          itemBuilder: (BuildContext context, int index) {
            return Container();
          },
        ),
      ],
    );
  }

  Widget _stackedItems() {
    List<Widget> positionedItems = [];
    List<MapEntry<int, Widget>> items = widget._items.asMap().entries.toList();
    Widget? centerItem;

    for (var item in items) {
      /// 实际差值
      double difference = pageValue - item.key;

      /// 左右差值超过最大堆叠差值量
      if (widget.needStackMax) {
        if (difference < -widget.stackMaxCount) {
          difference = -widget.stackMaxCount;
        }
        if (difference > widget.stackMaxCount) {
          difference = widget.stackMaxCount;
        }
      }

      /// 偏移差值比例
      double factor = difference.abs();

      /// 子项偏移
      Offset offset = Offset(
        -difference * widget.horizontalSpaceBetweenItems,
        -difference * widget.verticalSpaceBetweenItems,
      );

      /// 子项缩放比例
      double scale = factor > 1.1
          ? widget.noncentralScale
          : 1 - (factor * (1 - widget.noncentralScale));

      /// 子项透明度
      double opacity = factor > 0.9
          ? widget.noncentralOpacity
          : 1 - (factor * (1 - widget.noncentralOpacity));

      /// 按照堆叠效果将左右子项插入列表
      if (difference >= -0.3 && difference <= 0.3) {
        centerItem = Transform.translate(
          offset: offset,
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: widget.decorateCenter?.call(item.value) ?? item.value,
            ),
          ),
        );
      } else if (difference > 0.3) {
        positionedItems.add(Transform.translate(
          offset: offset,
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: item.value,
            ),
          ),
        ));
      } else if (difference < -0.3) {
        positionedItems.insert(
            0,
            Transform.translate(
              offset: offset,
              child: Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: item.value,
                ),
              ),
            ));
      }
    }

    /// 将中心子项添加到列表最后
    if (centerItem != null) {
      positionedItems.add(centerItem);
    }

    return Stack(
      alignment: widget.alignment,
      clipBehavior: widget.clipBehavior ?? Clip.hardEdge,
      children: positionedItems,
    );
  }
}
