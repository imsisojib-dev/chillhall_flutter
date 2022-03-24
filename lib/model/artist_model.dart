class ArtistModel {

  int? artistId;
  String? artistName;
  String? artistType;
  String? artistImage;
  String? coverImage;
  String? artistAlt;
  String? fb;
  String? artistSlug;
  String? twitter;
  String? instagram;
  String? details;
  String? promoVideo;
  String? heart;
  String? status;

  ArtistModel({
      this.artistId, 
      this.artistName, 
      this.artistType, 
      this.artistImage, 
      this.coverImage, 
      this.artistAlt, 
      this.fb, 
      this.artistSlug, 
      this.twitter, 
      this.instagram, 
      this.details, 
      this.promoVideo, 
      this.heart, 
      this.status,});

  ArtistModel.fromJson(dynamic json) {
    artistId = json['artist_id'];
    artistName = json['artist_name'];
    artistType = json['artist_type'];
    artistImage = json['artist_image'];
    coverImage = json['cover_image'];
    artistAlt = json['artist_alt'];
    fb = json['fb'];
    artistSlug = json['artist_slug'];
    twitter = json['twitter'];
    instagram = json['instagram'];
    details = json['details'];
    promoVideo = json['promo_video'];
    heart = json['heart'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['artist_id'] = artistId;
    map['artist_name'] = artistName;
    map['artist_type'] = artistType;
    map['artist_image'] = artistImage;
    map['cover_image'] = coverImage;
    map['artist_alt'] = artistAlt;
    map['fb'] = fb;
    map['artist_slug'] = artistSlug;
    map['twitter'] = twitter;
    map['instagram'] = instagram;
    map['details'] = details;
    map['promo_video'] = promoVideo;
    map['heart'] = heart;
    map['status'] = status;
    return map;
  }

}