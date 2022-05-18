import 'dart:convert';

import 'package:chillhall_app/model/requests/ticket_booking_model.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'api_repository.dart';

class BookingRepository{

  Future<String?> payNow(BuildContext context,TicketBookingModel model) async {
    model.accessToken = ApiRepository.accessToken;
    model.userId = Provider.of<AuthProvider>(context,listen: false).userData?.userId;
    model.currency = "BDT";
    var headers = {
      "Content-Type": "application/json",
    };
    model.accessToken= ApiRepository.accessToken;
    print("Booking Body: ${jsonEncode(model.toJson())}");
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