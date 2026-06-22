import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:proaims__project/features/bottomnavigationbar/model/category_modelclass.dart';

class BottomnavbarController with ChangeNotifier {
  CategoryModelClass? categories;
  Future<CategoryModelClass?> categoryFetch() async {
    final url = Uri.parse("https://thangals.schemeapp.com/api/categoryList");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        log("successfully fetched");
        final decodedata = jsonDecode(response.body);
        categories = CategoryModelClass.fromJson(decodedata);
      } else {
        log(response.statusCode.toString());
      }
      return categories;
    } catch (e) {
      log(e.toString());
    }
  }
}
