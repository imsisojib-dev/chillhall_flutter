class UpdateProfileRequest {
  String? accessToken;
  String? name;
  String? email;
  String? number;
  String? password;
  String? oldPassword;
  String? confimrPassword;
  int? userId;

  UpdateProfileRequest(
      {this.accessToken,
        this.name,
        this.email,
        this.number,
        this.password,
        this.oldPassword,
        this.confimrPassword,
        this.userId});

  UpdateProfileRequest.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
    password = json['password'];
    oldPassword = json['oldPassword'];
    confimrPassword = json['confimrPassword'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    data['password'] = this.password;
    data['oldPassword'] = this.oldPassword;
    data['confimrPassword'] = this.confimrPassword;
    data['user_id'] = this.userId;
    return data;
  }
}