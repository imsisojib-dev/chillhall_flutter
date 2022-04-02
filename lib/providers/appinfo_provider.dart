import 'package:chillhall_app/model/appinfo_model.dart';
import 'package:chillhall_app/repositories/appinfo_repository.dart';
import 'package:flutter/cupertino.dart';

class AppInfoProvider extends ChangeNotifier{
  final AppInfoRepository appInfoRepository;
  AppInfoProvider({required this.appInfoRepository}){
    getAppInfo();
  }

  //fields
  List<AppInfoModel> _appInfos = [];
  bool _loadingAppInfo = false;

  //getters
  List<AppInfoModel> get appInfos => _appInfos;
  bool get loadingAppInfo => _loadingAppInfo;

  void getAppInfo() async{
    _loadingAppInfo = true;
    notifyListeners();
    List<AppInfoModel>? parsedInfos = await appInfoRepository.getAppInfo();
    if(parsedInfos!=null){
      for (var item in parsedInfos){
        _appInfos.add(item);
      }
    }
    _loadingAppInfo = false;
    notifyListeners();
  }

}