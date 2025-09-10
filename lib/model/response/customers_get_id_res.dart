// To parse this JSON data, do
//
//     final customersGetRes = customersGetResFromJson(jsonString);

import 'dart:convert';

CustomersGetRes customersGetResFromJson(String str) => CustomersGetRes.fromJson(json.decode(str));

String customersGetResToJson(CustomersGetRes data) => json.encode(data.toJson());

class CustomersGetRes {
    int idx;
    String fullname;
    String phone;
    String email;
    String image;

    CustomersGetRes({
        required this.idx,
        required this.fullname,
        required this.phone,
        required this.email,
        required this.image,
    });

    factory CustomersGetRes.fromJson(Map<String, dynamic> json) => CustomersGetRes(
        idx: json["idx"],
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "idx": idx,
        "fullname": fullname,
        "phone": phone,
        "email": email,
        "image": image,
    };
}
