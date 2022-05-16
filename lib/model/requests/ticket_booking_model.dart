
class TicketBookingModel {
  String? accessToken;
  int? userId;
  int? eventId;
  int? totalAmount;
  String? totalScreen;
  String? currency;

  String? fullName;
  String? emailAddress;
  String? age;
  String? phoneNumber;
  String? countryCode;
  String? eventName;
  String? price;
  int? totalPrice;
  String? coupon;

  TicketBookingModel(
      {this.accessToken,
        this.userId,
        this.eventId,
        this.totalAmount,
        this.totalScreen,
        this.currency});

  TicketBookingModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    userId = json['user_id'];
    eventId = json['event_id'];
    totalAmount = json['total_amount'];
    totalScreen = json['total_screen'];
    currency = json['currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['user_id'] = this.userId;
    data['event_id'] = this.eventId;
    data['total_amount'] = this.totalAmount;
    data['total_screen'] = this.totalScreen;
    data['currency'] = this.currency;
    return data;
  }
}