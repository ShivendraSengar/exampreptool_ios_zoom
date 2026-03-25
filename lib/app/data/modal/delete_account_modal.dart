// To parse this JSON data, do
//
//     final deleteAccount = deleteAccountFromJson(jsonString);

import 'dart:convert';

DeleteAccount deleteAccountFromJson(String str) =>
    DeleteAccount.fromJson(json.decode(str));

String deleteAccountToJson(DeleteAccount data) => json.encode(data.toJson());

class DeleteAccount {
  bool? success;
  String? msg;

  DeleteAccount({
    this.success,
    this.msg,
  });

  factory DeleteAccount.fromJson(Map<String, dynamic> json) => DeleteAccount(
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
      };
}
