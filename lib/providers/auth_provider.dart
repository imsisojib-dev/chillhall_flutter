import 'dart:convert';

import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/login_model.dart';
import 'package:chillhall_app/model/signup_model.dart';
import 'package:chillhall_app/model/user_data.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/repositories/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier{
  final SharedPreferences sharedPreferences;
  final AuthRepository authRepository;

  AuthProvider({required this.sharedPreferences,required this.authRepository}){
    //check user is logged in or not
    checkUserDataInCache();

  }

  //flag fields
  bool _registerLoading = false;
  bool _loginLoading = false;
  bool _authStatus = false;
  UserData? _userData;

  //get
  bool get registerLoading => _registerLoading;
  bool get loginLoading => _loginLoading;
  bool get authenticationStatus => _authStatus;
  UserData? get userData => _userData;

  //setters
  updateRegistrationLoader(bool flag){
    _registerLoading = flag;
    notifyListeners();
  }

  updateLoginLoader(bool flag){
    _loginLoading = flag;
    notifyListeners();
  }

  updateAuthenticationStatus(bool flag){
    _authStatus = flag;
    notifyListeners();
  }

  Future<ResponseMap> register(SignUpModel model) async {
    updateRegistrationLoader(true);
    model.accessToken= ApiRepository.accessToken;
    ResponseMap apiResult = await authRepository.signup(model);

    //store data into shared preference
    _userData = UserData.fromJson(apiResult.result);
    sharedPreferences.setString("user_info", jsonEncode(_userData?.toJson()));
    updateAuthenticationStatus(apiResult.message=="1" || apiResult.message==1);
    updateRegistrationLoader(false);
    return apiResult;
  }

  Future<ResponseMap> login(LoginModel model) async {
    updateLoginLoader(true);
    model.accessToken= ApiRepository.accessToken;
    ResponseMap apiResult = await authRepository.login(model);
    updateAuthenticationStatus(apiResult.message=="1" || apiResult.message==1);
    updateLoginLoader(false);
    return apiResult;
  }

  void checkUserDataInCache(){
    var data = sharedPreferences.getString("user_info");
    if(data==null) return;
    _userData = UserData.fromJson(jsonDecode(data));
    if(_userData?.userId!=null) _authStatus = true;
    else _authStatus = false;
    notifyListeners();
  }

}