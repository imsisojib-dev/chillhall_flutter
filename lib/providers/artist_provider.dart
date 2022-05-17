import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/repositories/artist_repository.dart';
import 'package:flutter/cupertino.dart';

class ArtistProvider with ChangeNotifier{
  final ArtistRepository artistRepository;

  ArtistProvider({required this.artistRepository}){
    getArtists();
    getTop10Artist();
  }

  List<ArtistModel> _artistList = [];
  List<ArtistModel> _top10ArtistList = [];
  bool _loadingArtist = false;
  bool _loadingTop10Artist = false;

  //getters
  List<ArtistModel> get artistList => _artistList;
  List<ArtistModel> get top10ArtistList => _top10ArtistList;
  bool get loadingArtist => _loadingArtist;
  bool get loadingTop10Artist => _loadingTop10Artist;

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

  void getTop10Artist() async{
    _loadingTop10Artist = true;
    notifyListeners();
    List<ArtistModel>? parsedSliders = await artistRepository.getTop10Artist();
    if(parsedSliders!=null){
      for (var item in parsedSliders){
        _top10ArtistList.add(item);
      }
    }
    _loadingTop10Artist = false;
    notifyListeners();
  }


}