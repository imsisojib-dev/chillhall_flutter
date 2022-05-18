import 'dart:convert';

import 'package:chillhall_app/components/models/requests/create_event_request.dart';
import 'package:chillhall_app/model/event_model.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/responses/ticketlist_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import 'api_repository.dart';

class EventRepository{
  Future<List<EventModel>?> getUpComingEvents() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    http.Response response = await http.post(ApiRepository.convertToUri(ApiRepository.upcoming_events),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          EventModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }

  Future<List<EventModel>?> getAllEvents() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    http.Response response = await http.post(ApiRepository.convertToUri(ApiRepository.all_events),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          EventModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }

  Future<ResponseMap?> submitCreateEvent(CreateEventRequest request) async {
    request.accessToken = "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_";
    http.Response response = await http.post(ApiRepository.convertToUri(ApiRepository.create_event),body: jsonEncode(request.toJson()),);
    if(response.statusCode==200){
      print(response.body);
      return ResponseMap.fromMap(jsonDecode(response.body));
    }else{
      return null;
    }
  }

  Future<List<Ticket>?> getTicketList(BuildContext context) async {
    Map<String,dynamic> body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_",
      "user_id": "${Provider.of<AuthProvider>(context,listen: false).userData?.userId}",
    };
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.ticket_lists),body: jsonEncode(body),);
    if(response.statusCode==200){
      TicketListResponse ticketListResponse = TicketListResponse.fromJson(json.decode(response.body));
      return ticketListResponse.tickets;
    }else{
      return null;
    }
  }

  Future<String?> findTicket(BuildContext context,String emailAddress) async {
    Map<String,dynamic> body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_",
      "email_address": emailAddress,
    };
    print("Find Token Request: ${jsonEncode(body)}");
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.find_ticket_token),body: jsonEncode(body),);
    Map<String,dynamic> map = json.decode(response.body);
    print("Find Token Response: $map");
    if(map.containsKey("token")){
      return map["token"] as String?;
    }else {
      return null;
    }
  }

}