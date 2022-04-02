class LoginModel {
  String? accessToken;
  String? email;
  String? password;

  LoginModel({this.accessToken, this.email, this.password});

  LoginModel.fromJson(Map<String, dynamic> json) {
    //accessToken = json['access_token'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['email'] = this.email;
    data['password'] = this.password;
    return data;
  }
}