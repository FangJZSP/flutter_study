import 'package:flutter/material.dart';
import 'shimmer/shimmer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shimmer 测试',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ShimmerTestPage(),
    );
  }
}

class ShimmerTestPage extends StatelessWidget {
  const ShimmerTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shimmer 效果测试'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('基础 Shimmer 效果', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildBasicShimmer(),
            
            const SizedBox(height: 24),
            const Text('不同方向的 Shimmer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildDirectionShimmers(),
            
            const SizedBox(height: 24),
            const Text('加载占位符示例', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildLoadingPlaceholder(),
            
            const SizedBox(height: 24),
            const Text('自定义颜色和速度', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildCustomShimmer(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildBasicShimmer() {
    return Shimmer(
      color: Colors.white,
      colorOpacity: 0.3,
      duration: const Duration(seconds: 2),
      direction: const ShimmerDirection.fromLTRB(),
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
  
  Widget _buildDirectionShimmers() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDirectionShimmer(
                '左上到右下', 
                const ShimmerDirection.fromLTRB(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDirectionShimmer(
                '右上到左下', 
                const ShimmerDirection.fromRTLB(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDirectionShimmer(
                '左下到右上', 
                const ShimmerDirection.fromLBRT(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDirectionShimmer(
                '右下到左上', 
                const ShimmerDirection.fromRBLT(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDirectionShimmer(
                '左到右', 
                const ShimmerDirection.fromLeftToRight(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDirectionShimmer(
                '中左到右下', 
                const ShimmerDirection.fromCLBR(),
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildDirectionShimmer(String title, ShimmerDirection direction) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 8),
        Shimmer(
          color: Colors.white,
          colorOpacity: 0.3,
          duration: const Duration(seconds: 1),
          direction: direction,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: double.infinity,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildLoadingPlaceholder() {
    return Column(
      children: [
        // 头像和名称
        Row(
          children: [
            Shimmer(
              color: Colors.white,
              duration: const Duration(seconds: 1),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Shimmer(
                    color: Colors.white,
                    duration: const Duration(seconds: 1),
                    child: Container(
                      width: 150,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Shimmer(
                    color: Colors.white,
                    duration: const Duration(seconds: 1),
                    child: Container(
                      width: 100,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // 内容占位符
        for (int i = 0; i < 3; i++) ...[  
          Shimmer(
            color: Colors.white,
            duration: const Duration(seconds: 1),
            direction: const ShimmerDirection.fromLeftToRight(),
            child: Container(
              width: double.infinity,
              height: 16,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
  
  Widget _buildCustomShimmer() {
    return Row(
      children: [
        Expanded(
          child: Shimmer(
            color: Colors.blue,
            colorOpacity: 0.5,
            duration: const Duration(milliseconds: 800),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                '蓝色快速',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Shimmer(
            color: Colors.purple,
            colorOpacity: 0.3,
            duration: const Duration(seconds: 3),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                '紫色慢速',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }
}