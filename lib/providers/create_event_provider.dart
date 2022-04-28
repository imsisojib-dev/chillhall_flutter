import 'package:chillhall_app/components/models/requests/create_event_request.dart';
import 'package:chillhall_app/enums/dialog_type_enum.dart';
import 'package:chillhall_app/helpers/widget_helper.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/repositories/event_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CreateEventProvider extends ChangeNotifier{
  final EventRepository eventRepository;
  CreateEventProvider({required this.eventRepository});

  //fields
  CreateEventRequest _createEventRequest = CreateEventRequest();
  bool _loadingSubmission = false;

  //getters
  CreateEventRequest get createEventRequest => _createEventRequest;
  bool get loadingSubmission => _loadingSubmission;


  //methods
  updateCreateEventRequest(CreateEventRequest request){
    _createEventRequest = request;
    notifyListeners();
  }

  Future<void> submitData(BuildContext context) async {
    _loadingSubmission = true;
    notifyListeners();

    //call api here..
    ResponseMap? responseMap = await eventRepository.submitCreateEvent(createEventRequest);
    if(responseMap?.message == "1"){
      //show success dialog
      WidgetHelper.showAlertDialog(context, "Request Submitted", "Thank you for your Interest or Request, Your submission is successful & Our Team will contact with you within 24hours.", DialogTypeEnum.success);
      clearCreateEventRequestData();
    }else{
      Fluttertoast.showToast(msg: "Failed to upload your content.");
    }

    _loadingSubmission = false;
    notifyListeners();

  }

  void clearCreateEventRequestData(){
    _createEventRequest.artistCategory = null;
    _createEventRequest.artistName = null;
    _createEventRequest.email = null;
    _createEventRequest.description = null;
    _createEventRequest.hearAbout = null;
    _createEventRequest.contactNumber = null;
    _createEventRequest.artistBudget = null;
    _createEventRequest.venueAddress = null;
    _createEventRequest.endDate = null;
    _createEventRequest.startDate = null;
    _createEventRequest.genres = null;
    _createEventRequest.eventTime = null;
    _createEventRequest.eventName = null;
    _createEventRequest.platform = null;
    _createEventRequest.type = null;
    notifyListeners();
  }


}