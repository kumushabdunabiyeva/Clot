import 'dart:convert';

import 'package:clot_exam/model/clot_model.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class ClotService {
  static Future<ClotModel> getClotNews() async {
    try {
      final responce = await http.get(
        Uri.parse(
          'https://asos10.p.rapidapi.com/api/v1/getProductList?categoryId=27871&currency=USD&country=US&store=US&languageShort=en&sizeSchema=US&limit=50&offset=0&sort=recommended',
        ),
        headers: {
          'x-rapidapi-key' : "e52874bb85msh3a2f7142935a93ap184c5djsneb4b184ab3aa"
        }
      );
      if (responce.statusCode >= 200 && responce.statusCode < 300) {
        print(' clot news ${responce.body}');
        return ClotModel.fromJson(json.decode(responce.body));
      } else {
        print('Xatolik yuz berdi${responce.statusCode}');
        throw Exception();
      }
    } catch (e) {
      print('Xatolik yuz berdi catch $e');
      throw Exception();
    }
  }
}
