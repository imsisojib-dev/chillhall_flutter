import 'dart:convert';

import 'package:chillhall_app/model/artist_model.dart';
import 'package:http/http.dart';

import 'api_repository.dart';
import 'package:http/http.dart' as http;

class ArtistRepository{
  Future<List<ArtistModel>?> getArtists() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.artist_list),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          ArtistModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }

  Future<List<ArtistModel>?> getTop10Artist() async {
    var body = {
      "access_token": "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_"
    };
    Response response = await http.post(ApiRepository.convertToUri(ApiRepository.top_10_artist_list),body: body,);
    if(response.statusCode==200){
      return (json.decode(response.body) as List).map((i) =>
          ArtistModel.fromJson(i)).toList();
    }else{
      return null;
    }
  }

}