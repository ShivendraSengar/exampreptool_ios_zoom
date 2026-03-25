// To parse this JSON data, do
//
//     final userUpdateparams = userUpdateparamsFromJson(jsonString);

import 'dart:convert';

UserUpdateparams userUpdateparamsFromJson(String str) =>
    UserUpdateparams.fromJson(json.decode(str));

String userUpdateparamsToJson(UserUpdateparams data) =>
    json.encode(data.toJson());

class UserUpdateparams {
  String? id;
  String? source;
  String? intrestedCourse;
  String? email;
  String? name;

  UserUpdateparams({
    this.id,
    this.source,
    this.intrestedCourse,
    this.email,
    this.name,
  });

  factory UserUpdateparams.fromJson(Map<String, dynamic> json) =>
      UserUpdateparams(
        id: json["_id"],
        source: json["source"],
        intrestedCourse: json["intrestedCourse"],
        email: json["email"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "source": source,
        "intrestedCourse": intrestedCourse,
        "email": email,
        "name": name,
      };
}
