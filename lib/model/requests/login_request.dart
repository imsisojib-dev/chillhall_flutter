class LoginRequest {
  String? accessToken;
  String? email;
  String? password;

  LoginRequest({this.accessToken, this.email, this.password});

  LoginRequest.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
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