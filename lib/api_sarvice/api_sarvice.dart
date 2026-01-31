
import 'dart:convert';
import 'package:e_commerce_app/model/prodect_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<PhotoModel>> fetchPhotos() async {
    final response =
        await http.get(Uri.parse('https://picsum.photos/v2/list'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => PhotoModel.fromJson(e)).toList();
    } else {
      throw Exception("didnt get  images");
    }
  }
}
