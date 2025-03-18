import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

class FeishuMessageSender {
  final String webhookUrl;
  final String secret;

  FeishuMessageSender({
    required this.webhookUrl,
    required this.secret,
  });

  /// 生成签名
  String _generateSign(int timestamp) {
    String stringToSign = '$timestamp\n$secret';
    var hmacSha256 = Hmac(sha256, utf8.encode(secret));
    var digest = hmacSha256.convert(utf8.encode(stringToSign));
    return base64.encode(digest.bytes);
  }

  /// 发送文本消息
  Future<bool> sendTextMessage(String text) async {
    try {
      int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      String sign = _generateSign(timestamp);

      Map<String, dynamic> body = {
        'timestamp': timestamp,
        'msg_type': 'text',
        'content': {
          'text': text,
        }
      };

      final response = await http.post(
        Uri.parse(webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return responseData['code'] == 0;
      }
      return false;
    } catch (e) {
      print('发送消息失败: $e');
      return false;
    }
  }

  /// 发送富文本消息
  Future<bool> sendRichTextMessage({
    required String title,
    required List<Map<String, dynamic>> content,
  }) async {
    try {
      int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      String sign = _generateSign(timestamp);

      Map<String, dynamic> body = {
        'timestamp': timestamp,
        'sign': sign,
        'msg_type': 'post',
        'content': {
          'post': {
            'zh_cn': {
              'title': title,
              'content': content,
            }
          }
        }
      };

      final response = await http.post(
        Uri.parse(webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return responseData['code'] == 0;
      }
      return false;
    } catch (e) {
      print('发送富文本消息失败: $e');
      return false;
    }
  }

  /// 发送卡片消息
  Future<bool> sendCardMessage({
    required String title,
    required String content,
    String? imageKey,
    List<Map<String, dynamic>>? buttons,
  }) async {
    try {
      int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      String sign = _generateSign(timestamp);

      Map<String, dynamic> card = {
        'header': {
          'title': {
            'tag': 'plain_text',
            'content': title,
          },
          'template': 'blue',
        },
        'elements': [
          {
            'tag': 'div',
            'text': {
              'tag': 'plain_text',
              'content': content,
            }
          }
        ]
      };

      // 添加图片
      if (imageKey != null) {
        card['elements'].add({
          'tag': 'img',
          'img_key': imageKey,
          'alt': {'tag': 'plain_text', 'content': '图片'}
        });
      }

      // 添加按钮
      if (buttons != null && buttons.isNotEmpty) {
        card['elements'].add({
          'tag': 'action',
          'actions': buttons,
        });
      }

      Map<String, dynamic> body = {
        'timestamp': timestamp,
        'sign': sign,
        'msg_type': 'interactive',
        'card': card,
      };

      final response = await http.post(
        Uri.parse(webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return responseData['code'] == 0;
      }
      return false;
    } catch (e) {
      print('发送卡片消息失败: $e');
      return false;
    }
  }
}
