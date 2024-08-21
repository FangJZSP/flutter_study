import 'dart:convert';

class CustomModel {
  final String text;
  final int value;

  CustomModel({required this.text, required this.value});

  CustomModel.fromJson(Map<String, dynamic> json)
      : text = json['text'],
        value = json['value'];

  static Map<String, dynamic> toJson(CustomModel value) =>
      {'text': value.text, 'value': value.value};

  Map<String, dynamic> toJsonMap() => {'text': text, 'value': value};
}

/// Encode -> map 变 String
void main() {
  const Map data = {'text': 'foo', 'value': 2, 'status': false, 'extra': null};
  final String jsonString = jsonEncode(data);
  print(jsonString); // {"text":"foo","value":2,"status":false,"extra":null}

  final CustomModel cc = CustomModel(text: 'Dart', value: 123);

  // 提供将类转换为map的方法
  final jsonText = jsonEncode({'cc': cc},
      toEncodable: (Object? value) => value is CustomModel
          ? CustomModel.toJson(value)
          : throw UnsupportedError('Cannot convert to JSON: $value'));

  // 先转成map
  final jsonText1 = jsonEncode(cc.toJsonMap());

  print(jsonText); // {"cc":{"text":"Dart","value":123}}
  print(jsonText1); // {"text":"Dart","value":123}
}
