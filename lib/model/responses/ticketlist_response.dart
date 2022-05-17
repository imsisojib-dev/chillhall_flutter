class TicketListResponse {
  String? message;
  List<Ticket>? tickets;

  TicketListResponse({this.message, this.tickets});

  TicketListResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['tickets'] != null) {
      tickets = <Ticket>[];
      json['tickets'].forEach((v) {
        tickets!.add(Ticket.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.tickets != null) {
      data['tickets'] = this.tickets!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Ticket {
  int? orderId;
  int? userId;
  String? packageId;
  String? totalAmount;
  String? currency;
  String? totalScreen;
  String? ticketToken;
  String? name;
  String? email;
  String? number;
  String? password;
  String? type;
  int? eventId;
  int? artistId;
  String? eventTitle;
  String? eventCategory;
  String? eventDescription;
  String? image;
  String? eventImage;
  dynamic alt;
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

  Ticket(
      {this.orderId,
        this.userId,
        this.packageId,
        this.totalAmount,
        this.currency,
        this.totalScreen,
        this.ticketToken,
        this.name,
        this.email,
        this.number,
        this.password,
        this.type,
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
        this.eventPrice});

  Ticket.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    userId = json['user_id'];
    packageId = json['package_id'];
    totalAmount = json['total_amount'];
    currency = json['currency'];
    totalScreen = json['total_screen'];
    ticketToken = json['ticket_token'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
    password = json['password'];
    type = json['type'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['user_id'] = this.userId;
    data['package_id'] = this.packageId;
    data['total_amount'] = this.totalAmount;
    data['currency'] = this.currency;
    data['total_screen'] = this.totalScreen;
    data['ticket_token'] = this.ticketToken;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    data['password'] = this.password;
    data['type'] = this.type;
    data['event_id'] = this.eventId;
    data['artist_id'] = this.artistId;
    data['event_title'] = this.eventTitle;
    data['event_category'] = this.eventCategory;
    data['event_description'] = this.eventDescription;
    data['image'] = this.image;
    data['event_image'] = this.eventImage;
    data['alt'] = this.alt;
    data['trailer_video'] = this.trailerVideo;
    data['main_video'] = this.mainVideo;
    data['status'] = this.status;
    data['event_starts_date'] = this.eventStartsDate;
    data['event_starts_time'] = this.eventStartsTime;
    data['event_end_date'] = this.eventEndDate;
    data['price_of_event'] = this.priceOfEvent;
    data['date_of_event'] = this.dateOfEvent;
    data['event_slug'] = this.eventSlug;
    data['event_price'] = this.eventPrice;
    return data;
  }
}