// To parse this JSON data, do
//
//     final userUpdateResponse = userUpdateResponseFromJson(jsonString);

import 'dart:convert';

UserUpdateResponse userUpdateResponseFromJson(String str) =>
    UserUpdateResponse.fromJson(json.decode(str));

String userUpdateResponseToJson(UserUpdateResponse data) =>
    json.encode(data.toJson());

class UserUpdateResponse {
  bool? success;
  String? msg;

  UserUpdateResponse({
    this.success,
    this.msg,
  });

  factory UserUpdateResponse.fromJson(Map<String, dynamic> json) =>
      UserUpdateResponse(
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
      };
}
