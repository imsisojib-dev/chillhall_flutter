import 'dart:convert';

import 'package:chillhall_app/model/appinfo_model.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import 'api_repository.dart';

class AppInfoRepository{
  Future<List<AppInfoModel>?> getAppInfo() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.getInfo),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          AppInfoModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }
}