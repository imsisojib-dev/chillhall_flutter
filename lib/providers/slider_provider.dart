import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/slider_model.dart';
import 'package:chillhall_app/repositories/slider_repository.dart';
import 'package:flutter/cupertino.dart';

class SliderProvider extends ChangeNotifier{
  final SliderRepository sliderRepository;
  SliderProvider({required this.sliderRepository}){
    ///getting sliders while initializing
   getSliders();
  }

  //fields
  List<SliderModel> _sliders = [];
  bool _loading = false;

  //getters
  List<SliderModel> get sliders => _sliders;
  bool get loading => _loading;

  void getSliders() async{
    _loading = true;
    notifyListeners();
    List<SliderModel>? parsedSliders = await sliderRepository.getSliders();
    if(parsedSliders!=null){
      for (var item in parsedSliders){
        _sliders.add(item);
      }
    }
    _loading = false;
    notifyListeners();
  }

}