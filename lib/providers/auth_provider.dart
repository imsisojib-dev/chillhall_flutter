import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/login_model.dart';
import 'package:chillhall_app/model/signup_model.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/repositories/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier{
  final SharedPreferences sharedPreferences;
  final AuthRepository authRepository;

  //flag fields
  bool _registerLoading = false;
  bool _loginLoading = false;
  bool _authStatus = false;

  //get
  bool get registerLoading => _registerLoading;
  bool get loginLoading => _loginLoading;
  bool get authenticationStatus => _authStatus;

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

  AuthProvider({required this.sharedPreferences,required this.authRepository});

  Future<ResponseMap> register(SignUpModel model) async {
    updateRegistrationLoader(true);
    model.accessToken= ApiRepository.accessToken;
    ResponseMap apiResult = await authRepository.signup(model);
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

}