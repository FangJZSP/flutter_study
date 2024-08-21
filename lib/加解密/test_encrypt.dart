import 'package:encrypt/encrypt.dart';

void main() {
  const plainText = 'cy好帅';

  // 32位
  // final key = Key.fromSecureRandom(32);
  // 32位
  final key = Key.fromUtf8('12345678901234567890123456789012');
  final iv = IV.fromSecureRandom(16);
  final encrypter = Encrypter(AES(key));

  print('key: ${key.bytes}');

  // 加密
  final encrypted = encrypter.encrypt(plainText, iv: iv);

  // 解密
  final decrypted = encrypter.decrypt(encrypted, iv: iv);

  print('解密后: ${decrypted}');
  print('解密后bytes: ${encrypted.bytes}');
  print('解密后base16: ${encrypted.base16}');
  print('解密后base64: ${encrypted.base64}');
}
