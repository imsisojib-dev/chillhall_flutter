import 'package:flutter/cupertino.dart';

class BookingProvider extends ChangeNotifier{

  //states
  int _timelineIndex = 0;

  //getters
  int get timelineIndex => _timelineIndex;

  //setters
  set timelineIndex(int index) {
    _timelineIndex=index;
    notifyListeners();
  }

  //methods

}