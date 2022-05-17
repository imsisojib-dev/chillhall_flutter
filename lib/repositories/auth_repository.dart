import 'dart:convert';

import 'package:chillhall_app/model/requests/login_request.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/login_model.dart';
import 'package:chillhall_app/model/signup_model.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:http/http.dart';

import 'package:http/http.dart' as http;

import '../model/requests/update_profile_request.dart';

class AuthRepository{

  Future<ResponseMap> signup(SignUpModel model) async {
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.register),body: model.toJson());
    if(response.statusCode==200){
      return ResponseMap.fromString(response.body);
    }else{
      return ResponseMap(message: 2);
    }
  }

  Future<ResponseMap> login(LoginRequest model) async {
    print(model.toJson());
    var headers = {
      "Content-Type": "application/json",
    };
    model.accessToken= ApiRepository.accessToken;
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.login),body: json.encode(model.toJson()),headers: headers);
    if(response.statusCode==200){
      return ResponseMap.fromString(response.body);
    }else{
      return ResponseMap(message: 2);
    }
  }

  Future<ResponseMap> updateProfile(UpdateProfileRequest model) async {
    print(model.toJson());
    var headers = {
      "Content-Type": "application/json",
    };
    model.accessToken= ApiRepository.accessToken;
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.update_profile),body: json.encode(model.toJson()),headers: headers);
    if(response.statusCode==200){
      return ResponseMap.fromString(response.body);
    }else{
      return ResponseMap(message: 2);
    }
  }

}