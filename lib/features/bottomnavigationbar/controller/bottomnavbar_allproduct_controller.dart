import 'dart:convert';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:proaims__project/features/bottomnavigationbar/model/allproduct_modelclass.dart';

class BottomnavbarAllproductController with ChangeNotifier {
  AllProductModelClass? allproducts;
  Future<AllProductModelClass?> allproductFetch() async {
    final url = Uri.parse("https://thangals.schemeapp.com/api/AllProductList");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        log("successfully fetched");
        final decodedata = jsonDecode(response.body);
        allproducts = AllProductModelClass.fromJson(decodedata);
      } else {
        log(response.statusCode.toString());
      }
      return allproducts;
    } catch (e) {
      log(e.toString());
    }
  }
}
