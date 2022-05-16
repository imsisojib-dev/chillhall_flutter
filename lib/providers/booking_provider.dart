import 'package:chillhall_app/model/requests/ticket_booking_model.dart';
import 'package:flutter/cupertino.dart';

class BookingProvider extends ChangeNotifier{

  //states
  int _timelineIndex = 0;
  TicketBookingModel _ticketBookingModel = TicketBookingModel();

  //getters
  int get timelineIndex => _timelineIndex;
  TicketBookingModel get ticketBookingModel => _ticketBookingModel;

  //setters
  set timelineIndex(int index) {
    _timelineIndex=index;
    notifyListeners();
  }

  //methods
  void updateTicketBookingModel(TicketBookingModel model){
    _ticketBookingModel = model;
    notifyListeners();
  }

}