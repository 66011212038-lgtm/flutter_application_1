import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/config/config.dart';
import 'package:flutter_application_1/model/response/customers_get_id_res.dart';

class ProfilePage extends StatefulWidget {
  int cid = 0;
  ProfilePage({super.key, required this.cid});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Future<void> loadData;
  late CustomersGetRes customerIdxGetRes;

  TextEditingController fullnameCtl = TextEditingController();
  TextEditingController phontCtl = TextEditingController();
  TextEditingController emailCtl = TextEditingController();
  TextEditingController imgCtl = TextEditingController();
  @override
  void initState() {
    super.initState();
    loadData = loadDataAsync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ข้อมูลส่วนตัว'),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              //delete
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  children: [
                    Text(
                      "ยืนยันการลบข้อมูลไหม ?",
                      style: TextStyle(fontSize: 25),
                    ),
                    Row(
                      children: [
                        TextButton(onPressed: () {}, child: Text("ปิด")),
                        FilledButton(onPressed: delete, child: Text("ยืนยัน")),
                      ],
                    ),
                  ],
                ),
              );
            },
            itemBuilder: (context) => [
              PopupMenuItem(child: Text("ยกเลิกสมาชิก"), value: 'delete'),
            ],
          ),
        ],
      ),
      body: FutureBuilder(
        future: loadData,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState != ConnectionState.done) {
            return Center(child: CircularProgressIndicator());
          }
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 25, bottom: 8),
                  child: Center(
                    child: Image.network(customerIdxGetRes.image, width: 200),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    bottom: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("ชื่อ - นามสกุล"),
                      TextField(controller: fullnameCtl),

                      Text("หมายเลขโทรศัพท์"),
                      TextField(controller: phontCtl),

                      Text("อีเมล"),
                      TextField(controller: emailCtl),

                      Text("รูปภาพ"),
                      TextField(controller: imgCtl),
                    ],
                  ),
                ),

                Center(
                  child: FilledButton(
                    onPressed: update,
                    child: Text("บันทึกข้อมูล"),
                  ),
                ),

                // TextField(controller: fullnameCtl, customerIdxGetRes.fullname), //////
              ],
            ),
          );
        },
      ),
    );
  }

  void update() async {
    var config = await Configuration.getConfig();
    var url = config['apiEndpoint'];

    var json = {
      "fullname": fullnameCtl.text,
      "phone": phontCtl.text,
      "email": emailCtl.text,
      "image": imgCtl.text,
    };
    log(json.toString());

    var res = await http.put(
      Uri.parse('$url/customers/${widget.cid}'),
      headers: {"Content-Type": "application/json; charset=utf-8"},
      body: jsonEncode(json),
    );
    log(res.body);
    var data = jsonDecode(res.body);
    log(data['message']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("สำเร็จ"),
        content: Text(data['message']),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("ปิด"),
          ),
        ],
      ),
    );
  }

  void delete() async {
    var config = await Configuration.getConfig();
    var url = config['apiEndpoint'];

    var res = await http.delete(Uri.parse('$url/customers/${widget.cid}'));
    log(res.statusCode.toString());

    if (res.statusCode == 200) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('สำเร็จ'),
          content: Text('ลบข้อมูลสำเร็จ'),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('ปิด'),
            ),
          ],
        ),
      ).then((s) {
        Navigator.popUntil(context, (route) => route.isFirst);
      });
    } else {
      Navigator.pop(context);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('ผิดพลาด'),
          content: Text('ลบข้อมูลไม่สำเร็จ'),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('ปิด'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> loadDataAsync() async {
    var config = await Configuration.getConfig();
    String url = config['apiEndpoint'];
    var res = await http.get(Uri.parse('$url/customers/${widget.cid}'));
    log(res.body);
    customerIdxGetRes = customersGetResFromJson(res.body);
    fullnameCtl.text = customerIdxGetRes.fullname;
    phontCtl.text = customerIdxGetRes.phone;
    emailCtl.text = customerIdxGetRes.email;
    imgCtl.text = customerIdxGetRes.image;
  }
}
