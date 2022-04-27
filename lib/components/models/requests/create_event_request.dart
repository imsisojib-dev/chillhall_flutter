class CreateEventRequest {
  String? accessToken;
  String? eventName;
  String? eventTime;
  String? startDate;
  String? endDate;
  String? genres;
  String? eventLink;
  String? email;
  String? hearAbout;
  String? platform;
  String? contactNumber;
  String? description;
  String? venueAddress;
  String? artistBudget;
  String? type;

  //additional fields, not mentioned in api
  String? artistCategory;
  String? artistName;

  CreateEventRequest(
      {this.accessToken,
        this.eventName,
        this.eventTime,
        this.startDate,
        this.endDate,
        this.genres,
        this.eventLink,
        this.email,
        this.hearAbout,
        this.platform,
        this.contactNumber,
        this.description,
        this.venueAddress,
        this.artistBudget,
        this.type});

  CreateEventRequest.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    eventName = json['event_name'];
    eventTime = json['event_time'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    genres = json['genres'];
    eventLink = json['event_link'];
    email = json['email'];
    hearAbout = json['hear_about'];
    platform = json['platform'];
    contactNumber = json['contact_number'];
    description = json['description'];
    venueAddress = json['venue_address'];
    artistBudget = json['artist_budget'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token' : accessToken,
      'event_name' : eventName,
      'event_time' : eventTime,
      'start_date' : startDate,
      'end_date' : endDate,
      'genres' : genres,
      'event_link' : eventLink,
      'email' : email,
      'hear_about' : hearAbout,
      'platform' : platform,
      'contact_number' : contactNumber,
      'description' : description,
      'venue_address' : venueAddress,
      'artist_budget' : artistBudget,
      'type' : type,
    };
  }

  @override
  String toString() {
    return 'CreateEventRequest{accessToken: $accessToken, eventName: $eventName, eventTime: $eventTime, startDate: $startDate, endDate: $endDate, genres: $genres, eventLink: $eventLink, email: $email, hearAbout: $hearAbout, platform: $platform, contactNumber: $contactNumber, description: $description, venueAddress: $venueAddress, artistBudget: $artistBudget, type: $type, artistCategory: $artistCategory}';
  }
}