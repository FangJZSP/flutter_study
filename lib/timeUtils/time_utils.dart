import 'package:intl/intl.dart';

void main() {
  DateTime now = DateTime.now();
  String formattedDate = DateFormat('yyyy-MM').format(now);
  print(formattedDate); // 输出：2024-10
}
