import 'dart:io';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'chunk_file_upload.dart';

class ChunkUploadDemo extends StatefulWidget {
  const ChunkUploadDemo({Key? key}) : super(key: key);

  @override
  State<ChunkUploadDemo> createState() => _ChunkUploadDemoState();
}

class _ChunkUploadDemoState extends State<ChunkUploadDemo> {
  final Dio _dio = Dio();
  File? _selectedFile;
  double _uploadProgress = 0.0;
  bool _isUploading = false;
  String _statusMessage = '';

  // 选择文件
  Future<void> _pickFile() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedFile = File(pickedFile.path);
        _statusMessage = '已选择文件: ${_selectedFile!.path.split('/').last}';
        _uploadProgress = 0.0;
      });
    }
  }

  // 上传文件
  Future<void> _uploadFile() async {
    if (_selectedFile == null) {
      setState(() {
        _statusMessage = '请先选择文件';
      });
      return;
    }

    setState(() {
      _isUploading = true;
      _statusMessage = '准备上传...';
    });

    final uploader = ChunkFileUploader(
      dio: _dio,
      uploadUrl: 'https://your-api-endpoint.com/upload', // 替换为你的上传接口
      chunkSize: 1024 * 1024, // 1MB分片
      extraData: {
        'userId': 'user123',
        'token': 'your-auth-token',
      },
    );

    await uploader.uploadFile(
      file: _selectedFile!,
      onProgress: (progress) {
        setState(() {
          _uploadProgress = progress;
          _statusMessage = '上传中: ${(progress * 100).toStringAsFixed(2)}%';
        });
      },
      onSuccess: (response) {
        setState(() {
          _isUploading = false;
          _statusMessage = '上传成功!';
        });
        // 处理上传成功的响应
        print('上传成功: $response');
      },
      onError: (error) {
        setState(() {
          _isUploading = false;
          _statusMessage = '上传失败: ${error.toString()}';
        });
        print('上传失败: $error');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('大文件分片上传示例'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _isUploading ? null : _pickFile,
              child: const Text('选择文件'),
            ),
            const SizedBox(height: 16),
            if (_selectedFile != null) ...[
              Text('文件名: ${_selectedFile!.path.split('/').last}'),
              const SizedBox(height: 8),
              Text('文件大小: ${(_selectedFile!.lengthSync() / (1024 * 1024)).toStringAsFixed(2)} MB'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isUploading ? null : _uploadFile,
                child: const Text('开始上传'),
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(value: _uploadProgress),
              const SizedBox(height: 8),
              Text('进度: ${(_uploadProgress * 100).toStringAsFixed(2)}%'),
            ],
            const SizedBox(height: 16),
            Text(_statusMessage),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _dio.close();
    super.dispose();
  }
}