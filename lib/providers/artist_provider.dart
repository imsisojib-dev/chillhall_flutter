import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/repositories/artist_repository.dart';
import 'package:flutter/cupertino.dart';

class ArtistProvider with ChangeNotifier{
  final ArtistRepository artistRepository;

  ArtistProvider({required this.artistRepository}){
    getArtists();
  }

  List<ArtistModel> _artistList = [];
  bool _loadingArtist = false;

  //getters
  List<ArtistModel> get artistList => _artistList;
  bool get loadingArtist => _loadingArtist;

  void getArtists() async{
    _loadingArtist = true;
    notifyListeners();
    List<ArtistModel>? parsedSliders = await artistRepository.getArtists();
    if(parsedSliders!=null){
      for (var item in parsedSliders){
        _artistList.add(item);
      }
    }
    _loadingArtist = false;
    notifyListeners();
  }


}