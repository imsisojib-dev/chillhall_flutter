class UserData {
  int? userId;
  String? name;
  String? email;
  String? number;

  UserData({this.userId, this.name, this.email, this.number});

  UserData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    return data;
  }
}