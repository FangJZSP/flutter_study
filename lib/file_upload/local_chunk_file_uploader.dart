import 'dart:io';
import 'dart:math';
import 'package:path/path.dart' as path;

class LocalChunkFileUploader {
  final int chunkSize; // 每个分片的大小（字节）
  final String? targetDirectory; // 目标目录，如果为null则使用应用文档目录

  LocalChunkFileUploader({
    this.chunkSize = 1024 * 1024, // 默认1MB
    this.targetDirectory,
  });

  /// 模拟上传文件到本地目录
  /// [file] 要上传的文件
  /// [onProgress] 上传进度回调
  /// [onSuccess] 上传成功回调，返回最终合并后的文件路径
  /// [onError] 上传失败回调
  Future<void> uploadFile({
    required File file,
    required Function(double progress) onProgress,
    required Function(String finalFilePath) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    try {
      // 获取目标目录
      final Directory targetDir = await _getTargetDirectory();

      // 创建临时目录用于存储分片
      final tempDirName =
          'temp_chunks_${DateTime.now().millisecondsSinceEpoch}';
      final tempDir = Directory(path.join(targetDir.path, tempDirName));
      await tempDir.create(recursive: true);

      final fileSize = await file.length();
      final totalChunks = (fileSize / chunkSize).ceil();
      final fileName = file.path.split('/').last;

      // 已处理的分片数量
      int processedChunks = 0;

      // 分片处理
      for (int i = 0; i < totalChunks; i++) {
        final start = i * chunkSize;
        final end = min((i + 1) * chunkSize, fileSize);
        final chunkLength = end - start;

        // 读取文件分片
        final chunkBytes = await _readFileChunk(file, start, chunkLength);

        // 写入分片到临时文件
        final chunkFile = File(path.join(tempDir.path, 'chunk_$i'));
        await chunkFile.writeAsBytes(chunkBytes);

        // 更新进度
        processedChunks++;
        final progress = processedChunks / totalChunks;
        onProgress(progress);

        // 模拟网络延迟
        await Future.delayed(const Duration(milliseconds: 100));
      }

      // 所有分片处理完成，合并文件
      final mergedFilePath = path.join(targetDir.path, fileName);
      await _mergeChunks(tempDir.path, mergedFilePath, totalChunks);

      // 清理临时目录
      await tempDir.delete(recursive: true);

      // 返回成功
      onSuccess(mergedFilePath);
    } catch (e) {
      onError(e);
    }
  }

  /// 获取目标目录
  Future<Directory> _getTargetDirectory() async {
    if (targetDirectory != null) {
      final dir = Directory(targetDirectory!);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      return dir;
    } else {
      // 使用项目根目录下的downloads文件夹
      final projectDir = Directory('/Users/chengyu/project/flutter_study');
      final downloadDir = Directory(path.join(projectDir.path, 'downloads'));
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }
      return downloadDir;
    }
  }

  /// 读取文件的指定部分
  Future<List<int>> _readFileChunk(File file, int start, int length) async {
    final randomAccessFile = await file.open(mode: FileMode.read);
    try {
      await randomAccessFile.setPosition(start);
      return await randomAccessFile.read(length);
    } finally {
      await randomAccessFile.close();
    }
  }

  /// 合并分片文件
  Future<void> _mergeChunks(
      String tempDirPath, String outputFilePath, int totalChunks) async {
    final outputFile = File(outputFilePath);
    final outputSink = outputFile.openWrite();

    try {
      for (int i = 0; i < totalChunks; i++) {
        final chunkFile = File(path.join(tempDirPath, 'chunk_$i'));
        final chunkBytes = await chunkFile.readAsBytes();
        outputSink.add(chunkBytes);
      }
    } finally {
      await outputSink.close();
    }
  }
}
