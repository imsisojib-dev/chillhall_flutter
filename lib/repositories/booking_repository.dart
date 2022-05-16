import 'dart:convert';

import 'package:chillhall_app/model/requests/ticket_booking_model.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:http/http.dart' as http;

import 'api_repository.dart';

class BookingRepository{

  Future<String?> payNow() async {
    TicketBookingModel model = TicketBookingModel();
    model.accessToken = ApiRepository.accessToken;
    model.userId = 1;
    model.eventId = 1;
    model.totalScreen = "3";
    model.totalAmount = 3000;
    model.currency = "BDT";
    var headers = {
      "Content-Type": "application/json",
    };
    model.accessToken= ApiRepository.accessToken;
    http.Response response = await http.post(ApiRepository.convertToUri(ApiRepository.buy_ticket),body: json.encode(model.toJson()),headers: headers);
    if(response.statusCode==200){
      try{
        Map<String, dynamic> data = jsonDecode(response.body);
        return data["GatewayPageURL"] as String;
      }catch(e){
        return null;
      }
    }else{
      return null;
    }
  }

}