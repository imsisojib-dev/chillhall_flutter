class EventModel {
  EventModel({
      this.eventId, 
      this.artistId, 
      this.eventTitle, 
      this.eventCategory, 
      this.eventDescription, 
      this.image, 
      this.eventImage, 
      this.alt, 
      this.trailerVideo, 
      this.mainVideo, 
      this.status, 
      this.eventStartsDate, 
      this.eventStartsTime, 
      this.eventEndDate, 
      this.priceOfEvent, 
      this.dateOfEvent, 
      this.eventSlug, 
      this.eventPrice, 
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
      this.heart,});

  EventModel.fromJson(dynamic json) {
    eventId = json['event_id'];
    artistId = json['artist_id'];
    eventTitle = json['event_title'];
    eventCategory = json['event_category'];
    eventDescription = json['event_description'];
    image = json['image'];
    eventImage = json['event_image'];
    alt = json['alt'];
    trailerVideo = json['trailer_video'];
    mainVideo = json['main_video'];
    status = json['status'];
    eventStartsDate = json['event_starts_date'];
    eventStartsTime = json['event_starts_time'];
    eventEndDate = json['event_end_date'];
    priceOfEvent = json['price_of_event'];
    dateOfEvent = json['date_of_event'];
    eventSlug = json['event_slug'];
    eventPrice = json['event_price'];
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
  }
  int? eventId;
  int? artistId;
  String? eventTitle;
  String? eventCategory;
  String? eventDescription;
  String? image;
  String? eventImage;
  String? alt;
  String? trailerVideo;
  String? mainVideo;
  String? status;
  String? eventStartsDate;
  String? eventStartsTime;
  String? eventEndDate;
  String? priceOfEvent;
  String? dateOfEvent;
  String? eventSlug;
  String? eventPrice;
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

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['event_id'] = eventId;
    map['artist_id'] = artistId;
    map['event_title'] = eventTitle;
    map['event_category'] = eventCategory;
    map['event_description'] = eventDescription;
    map['image'] = image;
    map['event_image'] = eventImage;
    map['alt'] = alt;
    map['trailer_video'] = trailerVideo;
    map['main_video'] = mainVideo;
    map['status'] = status;
    map['event_starts_date'] = eventStartsDate;
    map['event_starts_time'] = eventStartsTime;
    map['event_end_date'] = eventEndDate;
    map['price_of_event'] = priceOfEvent;
    map['date_of_event'] = dateOfEvent;
    map['event_slug'] = eventSlug;
    map['event_price'] = eventPrice;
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
    return map;
  }

}