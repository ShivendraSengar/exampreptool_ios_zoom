// To parse this JSON data, do
//
//     final generateNewTokenModal = generateNewTokenModalFromJson(jsonString);

import 'dart:convert';

GenerateNewTokenModal generateNewTokenModalFromJson(String str) =>
    GenerateNewTokenModal.fromJson(json.decode(str));

String generateNewTokenModalToJson(GenerateNewTokenModal data) =>
    json.encode(data.toJson());

class GenerateNewTokenModal {
  int? code;
  bool? success;
  String? message;
  String? data;

  GenerateNewTokenModal({
    this.code,
    this.success,
    this.message,
    this.data,
  });

  factory GenerateNewTokenModal.fromJson(Map<String, dynamic> json) =>
      GenerateNewTokenModal(
        code: json["code"],
        success: json["success"],
        message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "message": message,
        "data": data,
      };
}
