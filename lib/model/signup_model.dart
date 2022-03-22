class SignUpModel {
  String? accessToken;
  String? name;
  String? email;
  String? password;

  SignUpModel({this.accessToken, this.name, this.email, this.password});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    //accessToken = json['access_token'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    return data;
  }
}