import 'package:chillhall_app/model/Event_model.dart';
import 'package:chillhall_app/repositories/event_repository.dart';
import 'package:flutter/cupertino.dart';

class EventProvider with ChangeNotifier{
  final EventRepository eventRepository;
  EventProvider({required this.eventRepository}){
    ///getting events while initializing
    getUpComingEvents();
    getAllEvents();
  }

  //fields
  List<EventModel> _upComingEventList = [];
  List<EventModel> _allEvents = [];
  bool _loadingUpComingEvent = false;
  bool _loadingAllEvents = false;

  //getters
  List<EventModel> get upComingEventList => _upComingEventList;
  List<EventModel> get allEvents => _allEvents;
  bool get loadingUpComingEvent => _loadingUpComingEvent;
  bool get loadingAllEvent => _loadingAllEvents;

  void getUpComingEvents() async{
    _loadingUpComingEvent = true;
    notifyListeners();
    List<EventModel>? parsedSliders = await eventRepository.getUpComingEvents();
    if(parsedSliders!=null){
      for (var item in parsedSliders){
        _upComingEventList.add(item);
      }
    }
    _loadingUpComingEvent = false;
    notifyListeners();
  }

  void getAllEvents() async{
    _loadingAllEvents = true;
    notifyListeners();
    List<EventModel>? parsedSliders = await eventRepository.getAllEvents();
    if(parsedSliders!=null){
      for (var item in parsedSliders){
        _allEvents.add(item);
      }
    }
    _loadingAllEvents = false;
    notifyListeners();
  }

}