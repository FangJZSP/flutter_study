import 'package:flutter/material.dart';
import 'feishu_message_sender.dart';

void main() {
  runApp(const FeishuMessageDemo());
}

class FeishuMessageDemo extends StatefulWidget {
  const FeishuMessageDemo({Key? key}) : super(key: key);

  @override
  State<FeishuMessageDemo> createState() => _FeishuMessageDemoState();
}

class _FeishuMessageDemoState extends State<FeishuMessageDemo> {
  final TextEditingController _messageController = TextEditingController();
  String _status = '';
  bool _isSending = false;

  // 创建飞书消息发送器
  final FeishuMessageSender _sender = FeishuMessageSender(
    webhookUrl:
        'https://open.feishu.cn/open-apis/bot/v2/hook/d69f4022-f193-4cb2-8b1f-0706a938903b',
    secret: 'rA4gjWq6T0qQcnnuHSmvVd',
  );

  // 发送文本消息
  Future<void> _sendTextMessage() async {
    if (_messageController.text.isEmpty) {
      setState(() {
        _status = '消息不能为空';
      });
      return;
    }

    setState(() {
      _isSending = true;
      _status = '正在发送...';
    });

    bool success = await _sender.sendTextMessage(_messageController.text);

    setState(() {
      _isSending = false;
      _status = success ? '发送成功' : '发送失败';
    });
  }

  // 发送富文本消息
  Future<void> _sendRichTextMessage() async {
    setState(() {
      _isSending = true;
      _status = '正在发送富文本消息...';
    });

    List<Map<String, dynamic>> content = [
      {
        'tag': 'text',
        'text': '这是一条来自Flutter应用的',
      },
      {
        'tag': 'a',
        'text': '富文本消息',
        'href': 'https://www.feishu.cn',
      },
      {
        'tag': 'text',
        'text': '消息内容: ${_messageController.text}',
      }
    ];

    bool success = await _sender.sendRichTextMessage(
      title: 'Flutter应用消息',
      content: content,
    );

    setState(() {
      _isSending = false;
      _status = success ? '富文本消息发送成功' : '富文本消息发送失败';
    });
  }

  // 发送卡片消息
  Future<void> _sendCardMessage() async {
    setState(() {
      _isSending = true;
      _status = '正在发送卡片消息...';
    });

    List<Map<String, dynamic>> buttons = [
      {
        'tag': 'button',
        'text': {
          'tag': 'plain_text',
          'content': '查看详情',
        },
        'url': 'https://www.feishu.cn',
        'type': 'primary',
      }
    ];

    bool success = await _sender.sendCardMessage(
      title: 'Flutter应用通知',
      content: _messageController.text.isEmpty
          ? '这是一条卡片消息'
          : _messageController.text,
      buttons: buttons,
    );

    setState(() {
      _isSending = false;
      _status = success ? '卡片消息发送成功' : '卡片消息发送失败';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('飞书消息推送示例'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _messageController,
                decoration: const InputDecoration(
                  labelText: '消息内容',
                  hintText: '请输入要发送的消息',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isSending ? null : _sendTextMessage,
                child: const Text('发送文本消息'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _isSending ? null : _sendRichTextMessage,
                child: const Text('发送富文本消息'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _isSending ? null : _sendCardMessage,
                child: const Text('发送卡片消息'),
              ),
              const SizedBox(height: 16),
              Text(
                _status,
                style: TextStyle(
                  color: _status.contains('成功') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}
