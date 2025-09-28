/// token : "QpwL5tke4Pnpja7X4"

class UserModel {
  UserModel({
      String? token,
      String? userName,
  }) {
    _token = token;
}

  UserModel.fromJson(dynamic json) {
    _token = json['token'];
  }
  String? _token;
UserModel copyWith({  String? token,
}) => UserModel(  token: token ?? _token,
);
  String? get token => _token;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['token'] = _token;
    return map;
  }

}