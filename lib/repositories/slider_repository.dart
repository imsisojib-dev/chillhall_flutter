import 'dart:convert';

import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/slider_model.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import 'api_repository.dart';

class SliderRepository{
  Future<List<SliderModel>?> getSliders() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.home_sliders),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          SliderModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }
}