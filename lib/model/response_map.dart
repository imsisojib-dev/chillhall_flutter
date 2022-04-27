import 'dart:convert';

class ResponseMap{
  var status ;
  var message;
  dynamic result;

  ResponseMap({this.status,this.message,this.result});

  static const String k_status = "status";

  static const String k_message = "message";

  static const String k_result = "result";


  Map<String, dynamic> toMap() =>
      {
        k_status: status,
        k_message: message,
        k_result: result,
      };


  static ResponseMap fromString(String mapString) {
    return fromMap(jsonDecode(mapString));
  }

  static ResponseMap fromMap(Map mapData){
    ResponseMap sData = ResponseMap();
    sData.status = mapData[k_status];
    sData.message = mapData[k_message];
    sData.result = mapData[k_result];
    return sData;
  }

}