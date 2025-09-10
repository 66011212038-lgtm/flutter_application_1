import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/config/config.dart';
import 'package:flutter_application_1/model/response/trip_idx_get_res.dart';

class TripPage extends StatefulWidget {
  int idx = 0;
  TripPage({super.key, required this.idx});

  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {
  String url = '';
  late TripIdxGetRes tripIdxGetRes;
  late Future<void> loadData;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData = loadDataAsync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("รายละเอียดทริป")),
      body: FutureBuilder(
        future: loadData,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState != ConnectionState.done) {
            return Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    tripIdxGetRes.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 0, 20),
                  child: Text(
                    tripIdxGetRes.country,
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                Center(
                  child: Image.network(
                    tripIdxGetRes.coverimage,
                    width: 380,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 380,
                        height: 230,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 14, 15, 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ราคา ${tripIdxGetRes.price.toString()} บาท",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        tripIdxGetRes.country,
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: Text(
                    tripIdxGetRes.detail,
                    style: TextStyle(fontSize: 15),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 15, 0, 70),
                  child: Center(
                    child: FilledButton(
                      onPressed: () {},
                      child: Text("จองเลย"),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> loadDataAsync() async {
    var config = await Configuration.getConfig();
    url = config['apiEndpoint'];
    var res = await http.get(Uri.parse('$url/trips/${widget.idx}'));
    log(res.body);
    tripIdxGetRes = tripIdxGetResFromJson(res.body);
  }
}