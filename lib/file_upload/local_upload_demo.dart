import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'local_chunk_file_uploader.dart';

void main() {
  // 确保Flutter绑定初始化
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LocalUploadDemo());
}

class LocalUploadDemo extends StatefulWidget {
  const LocalUploadDemo({Key? key}) : super(key: key);

  @override
  State<LocalUploadDemo> createState() => _LocalUploadDemoState();
}

class _LocalUploadDemoState extends State<LocalUploadDemo> {
  File? _selectedFile;
  double _uploadProgress = 0.0;
  bool _isUploading = false;
  String _statusMessage = '';
  String? _outputFilePath;

  // 选择文件
  Future<void> _pickFile() async {
    try {
      // 直接使用image_picker，它会自动请求权限
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedFile = File(pickedFile.path);
          _statusMessage = '已选择文件: ${_selectedFile!.path.split('/').last}';
          _uploadProgress = 0.0;
          _outputFilePath = null;
        });
      }
    } catch (e) {
      setState(() {
        _statusMessage = '选择文件失败: $e';
      });
      print('选择文件错误: $e');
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
      _statusMessage = '准备处理...';
    });

    // 使用项目根目录作为目标目录
    final projectDir = '/Users/chengyu/project/flutter_study';
    final targetDir = path.join(projectDir, 'downloads');

    final uploader = LocalChunkFileUploader(
      chunkSize: 1024 * 1024, // 1MB分片
      targetDirectory: targetDir,
    );

    await uploader.uploadFile(
      file: _selectedFile!,
      onProgress: (progress) {
        setState(() {
          _uploadProgress = progress;
          _statusMessage = '处理中: ${(progress * 100).toStringAsFixed(2)}%';
        });
      },
      onSuccess: (finalFilePath) {
        setState(() {
          _isUploading = false;
          _statusMessage = '处理成功!';
          _outputFilePath = finalFilePath;
        });
        print('文件已保存到: $finalFilePath');
      },
      onError: (error) {
        setState(() {
          _isUploading = false;
          _statusMessage = '处理失败: ${error.toString()}';
        });
        print('处理失败: $error');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('本地文件分片处理示例'),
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
                Text(
                    '文件大小: ${(_selectedFile!.lengthSync() / (1024 * 1024)).toStringAsFixed(2)} MB'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _isUploading ? null : _uploadFile,
                  child: const Text('开始处理'),
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(value: _uploadProgress),
                const SizedBox(height: 8),
                Text('进度: ${(_uploadProgress * 100).toStringAsFixed(2)}%'),
              ],
              const SizedBox(height: 16),
              Text(_statusMessage),
              if (_outputFilePath != null) ...[
                const SizedBox(height: 16),
                Text('输出文件路径: $_outputFilePath'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    // 打开文件的逻辑
                  },
                  child: const Text('打开文件'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
