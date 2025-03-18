import 'dart:io';
import 'dart:math';
import 'package:dio/dio.dart';

class ChunkFileUploader {
  final Dio dio;
  final String uploadUrl;
  final int chunkSize; // 每个分片的大小（字节）
  final Map<String, dynamic>? extraData; // 额外的表单数据

  ChunkFileUploader({
    required this.dio,
    required this.uploadUrl,
    this.chunkSize = 1024 * 1024, // 默认1MB
    this.extraData,
  });

  /// 上传文件
  /// [file] 要上传的文件
  /// [onProgress] 上传进度回调
  /// [onSuccess] 上传成功回调
  /// [onError] 上传失败回调
  Future<void> uploadFile({
    required File file,
    required Function(double progress) onProgress,
    required Function(dynamic response) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    try {
      final fileSize = await file.length();
      final totalChunks = (fileSize / chunkSize).ceil();
      final fileName = file.path.split('/').last;
      final fileExt = fileName.split('.').last;

      // 生成唯一的文件标识符
      final fileId =
          '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000)}';

      // 已上传的分片数量
      int uploadedChunks = 0;

      for (int i = 0; i < totalChunks; i++) {
        final start = i * chunkSize;
        final end = min((i + 1) * chunkSize, fileSize);
        final chunkLength = end - start;

        // 读取文件分片
        final chunkBytes = await _readFileChunk(file, start, chunkLength);

        // 创建分片的FormData
        final formData = FormData.fromMap({
          'file': MultipartFile.fromBytes(
            chunkBytes,
            filename: fileName,
          ),
          'chunk': i,
          'chunks': totalChunks,
          'fileId': fileId,
          'fileSize': fileSize,
          'fileName': fileName,
          'fileExt': fileExt,
          ...?extraData,
        });

        // 上传分片
        final response = await dio.post(
          uploadUrl,
          data: formData,
          options: Options(
            headers: {
              'Content-Type': 'multipart/form-data',
            },
          ),
        );

        // 更新进度
        uploadedChunks++;
        final progress = uploadedChunks / totalChunks;
        onProgress(progress);

        // 如果是最后一个分片，则返回成功
        if (i == totalChunks - 1) {
          onSuccess(response.data);
        }
      }
    } catch (e) {
      onError(e);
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

  /// 取消上传（如果需要）
  void cancelUpload() {
    dio.close(force: true);
  }
}
