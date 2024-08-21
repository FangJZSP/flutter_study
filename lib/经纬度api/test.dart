import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_study/%E7%BB%8F%E7%BA%AC%E5%BA%A6api/geo_country_model.dart';
import 'package:http/http.dart' as http;

Future<void> main() async {
  var dio = Dio();
  var headers = {
    'X-CSCAPI-KEY': 'WXJZck9sTXhUZW8yOVBtU0czQzRkRDlKZG55NUhzNG1PWm1FT29paA=='
  };

  Options o = Options()..headers = headers;

  var response = await dio.getUri(
      Uri.parse('https://api.countrystatecity.in/v1/countries'),
      options: o);

  List<GeoCountryModel> countries = [];

  if (response.statusCode == 200) {
    print(response);
    if (response.data is List) {
      for (var e in (response.data as List)) {
        countries.add(GeoCountryModel.fromJson(jsonDecode(jsonEncode(e))));
      }
    }
    print('----');
  } else {
    print(response);
  }
}
