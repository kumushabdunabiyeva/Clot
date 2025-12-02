import 'package:clot_exam/model/clot_model.dart';
import 'package:clot_exam/service/clot_service.dart';
import 'package:flutter/material.dart';


class ClotProvider extends ChangeNotifier {
  
  Future<dynamic>getClotNews()async{
    try {
      final result = await ClotService.getClotNews();
      if (result.runtimeType == ClotModel) {
        return result;
      }
    } catch (e) {
      return 'Error occured';
    }
  }
 int currentIndex = 0;



}