import 'dart:convert';

import 'package:chillhall_app/model/requests/login_request.dart';
import 'package:chillhall_app/model/requests/update_profile_request.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/login_model.dart';
import 'package:chillhall_app/model/signup_model.dart';
import 'package:chillhall_app/model/user_data.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/repositories/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier{
  final SharedPreferences sharedPreferences;
  final AuthRepository authRepository;

  AuthProvider({required this.sharedPreferences,required this.authRepository}){
    checkAuthentication();
  }

  //flag fields
  bool _registerLoading = false;
  bool _loginLoading = false;
  bool _authStatus = false;
  bool _loadingUpdateProfile = false;
  UserData? _userData;
  LoginRequest _loginRequest = LoginRequest();
  UpdateProfileRequest _updateProfileRequest = UpdateProfileRequest();

  //get
  bool get registerLoading => _registerLoading;
  bool get loginLoading => _loginLoading;
  bool get authStatus => _authStatus;
  bool get loadingUpdateProfile => _loadingUpdateProfile;
  UserData? get userData => _userData;
  LoginRequest get loginRequest => _loginRequest;
  UpdateProfileRequest get profileUpdateRequest => _updateProfileRequest;

  //setters
  updateRegistrationLoader(bool flag){
    _registerLoading = flag;
    notifyListeners();
  }

  updateLoginLoader(bool flag){
    _loginLoading = flag;
    notifyListeners();
  }

  updateProfileUpdateLoading(bool flag){
    _loadingUpdateProfile = flag;
    notifyListeners();
  }

  updateAuthenticationStatus(bool flag){
    _authStatus = flag;
    notifyListeners();
  }

  updateLoginRequest(LoginRequest request){
    _loginRequest = request;
    notifyListeners();
  }

  updateProfileRequest(UpdateProfileRequest request){
    _updateProfileRequest = request;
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

  Future<ResponseMap> login() async {
    ResponseMap responseMap = ResponseMap();
    if(_loginRequest.email==null){
      responseMap.message= "Email can't be empty.";
      return responseMap;
    }
    if(_loginRequest.email!.isEmpty){
      responseMap.message= "Email can't be empty.";
      return responseMap;
    }

    if(_loginRequest.password==null){
      responseMap.message= "Password can't be empty.";
      return responseMap;
    }

    if(_loginRequest.password!.length<6 || _loginRequest.password!.isEmpty){
      responseMap.message= "Password must be at least 6 characters.";
      return responseMap;
    }

    updateLoginLoader(true);
    ResponseMap apiResult = await authRepository.login(_loginRequest);
    //store data into shared preference
    if(apiResult.message=="1" || apiResult.message==1){
      _userData = UserData.fromJson(apiResult.result);
      sharedPreferences.setString("user_info", jsonEncode(_userData?.toJson()));
      //clearing data
      _loginRequest.password = null;
      _loginRequest.email = null;
      updateAuthenticationStatus(true);
    }else{
      updateAuthenticationStatus(false);
      apiResult.message = "Failed to login. Please check email & password.";
    }

    updateLoginLoader(false);
    return apiResult;
  }

  Future<void> updateProfile() async {

    //setting email
    _updateProfileRequest.email = _userData?.email;
    _updateProfileRequest.userId = _userData?.userId;

    if(_updateProfileRequest.name==null){
      Fluttertoast.showToast(msg: "Name can't be empty.");
      return;
    }
    if(_updateProfileRequest.name!.isEmpty){
      Fluttertoast.showToast(msg: "Name can't be empty.");
      return;
    }

    if(_updateProfileRequest.email==null){
      Fluttertoast.showToast(msg: "Email can't be empty.");
      return;
    }
    if(_updateProfileRequest.email!.isEmpty){
      Fluttertoast.showToast(msg: "Email can't be empty.");
      return;
    }

    if(_updateProfileRequest.password==null){
      Fluttertoast.showToast(msg: "New password can't be empty.");
      return;
    }
    if(_updateProfileRequest.email!.isEmpty){
      Fluttertoast.showToast(msg: "New Password can't be empty.");
      return;
    }

    if(_updateProfileRequest.password != _updateProfileRequest.confimrPassword){
      Fluttertoast.showToast(msg: "Password does not match!");
      return;
    }

    updateProfileUpdateLoading(true);

    ResponseMap apiResult = await authRepository.updateProfile(_updateProfileRequest);

    if(apiResult.message==1 || apiResult.message=="1"){
      Fluttertoast.showToast(msg: "Profile Updated Successfully.");

      _userData?.name = _updateProfileRequest.name;
      _userData?.email = _updateProfileRequest.email;
      sharedPreferences.setString("user_info", jsonEncode(_userData?.toJson()));
      _updateProfileRequest = UpdateProfileRequest();
    }
    else Fluttertoast.showToast(msg: "Failed to update profile.");

    updateProfileUpdateLoading(false);
    return;
  }

  void checkAuthentication(){
    var data = sharedPreferences.getString("user_info");
    print("Local User Data: $data");
    if(data==null) return;
    if(data.isEmpty) return;
    _userData = UserData.fromJson(jsonDecode(data));
    if(_userData?.userId!=null) _authStatus = true;
    else _authStatus = false;
    notifyListeners();
  }

  void logout(){
    sharedPreferences.setString("user_info","");
    _authStatus = false;
    _userData = null;
    notifyListeners();
  }

}