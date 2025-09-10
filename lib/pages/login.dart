import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config.dart';
import 'package:flutter_application_1/config/internal_config/internal_config.dart';
import 'package:flutter_application_1/model/request/customers_login_post_req.dart';
import 'package:flutter_application_1/model/response/customers_login_post_res.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:flutter_application_1/pages/register.dart';
import 'package:flutter_application_1/pages/showtrip.dart';
import 'package:http/http.dart' as http;
//import 'package:flutter_ui_1/config/internal_config.dart';

class LoginPage extends StatefulWidget {
  int idx = 0;
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String text = '';
  int number = 0;
  String phoneNo = '';
  TextEditingController phoneNoCtl = TextEditingController();

  String url = '';
  @override
  void initState() {
    super.initState();

     Configuration.getConfig().then(
      (config) {
       url = config['apiEndpoint'];
      },
     );
  }
 
  TextEditingController passwordCtl = TextEditingController();
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page')),
      body: SingleChildScrollView(
        // width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onDoubleTap: () {
                  log("onDoubleTap is fired");
                },
                child: Image.asset('assets/images/image/tibett.png'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: 
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('หมายเลขโทรศัพท์', style: TextStyle(fontSize: 16, color: Colors.black),),
                  TextField(
                    controller: phoneNoCtl,
                    decoration: InputDecoration(
                      border:OutlineInputBorder(),
                      hintText:  'กรุณากรอกหมายเลขโทรศัพท์',
                    ),
                  ),
                ],
              ),
            ),
              
            Padding(
              
              padding: const EdgeInsets.all(8.0),
              child: 
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("รหัสผ่าน",style: TextStyle(fontSize: 16, color: Colors.black),),
                  TextField(
                    controller: passwordCtl,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "กรุณากรอกรหัสผ่าน",
                    
                      ),
                  ),
                ],
              ),
            ),

            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 0)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: register,
                  child: const Text(
                    'ลงทะเบียนใหม่',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    FilledButton(
                      onPressed: () => login('admin1234', '1234'),
                      child: const Text('เข้าสู่ระบบ'),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

 
  void login(String phone, String password) {
    var data = {"phone": "0817399999", "password": "1111"};
    CustomerLoginPostRequest req = CustomerLoginPostRequest(
      phone: phoneNoCtl.text,
      password: passwordCtl.text,
    );
    http
        .post(
          Uri.parse("$API_ENDPOINT/customers/login"),
          headers: {"Content-Type": "application/json; charset=utf-8"},
          body: customerLoginPostRequestToJson(req),
        )
        .then((value) {
          log(value.body);
          CustomerLoginPostResponse customerLoginPostResponse =
              customerLoginPostResponseFromJson(value.body);
          log(customerLoginPostResponse.customer.fullname);
          log(customerLoginPostResponse.customer.email);
          log(customerLoginPostResponse.customer.idx.toString());
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ShowTripPage(cid: customerLoginPostResponse.customer.idx),
            ),
          );
        })
        .catchError((error) {
          log('Error $error');
        });
  }

  void register() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterPage(),
    ));
  }

}
