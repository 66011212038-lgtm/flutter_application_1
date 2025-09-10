import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config.dart';
//import 'package:flutter_application_1/model/trip_get_res.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/config/config.dart';
import 'package:flutter_application_1/model/response/trip_get_res.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:flutter_application_1/pages/trip.dart';

class ShowTripPage extends StatefulWidget {
  int cid = 0;
  ShowTripPage({super.key, required this.cid}); //บังคับรับ cid

  @override
  State<ShowTripPage> createState() => _ShowTripPageState();
}

class _ShowTripPageState extends State<ShowTripPage> {
  String url = '';
  List<TripGetResponse> tripGetResponses = [];
  late Future<void> loadData;
  String selectedZone = "ทั้งหมด"; // สำหรับเก็บ zone ที่เลือก

  get value => null;

  @override
  void initState() {
    super.initState();
    // Configuration.getConfig().then((config) {
    //   url = config['apiEndpoint'];
    // });
    loadData = loadDataAsync();
  }

  // ฟังก์ชันกรองทริปตาม selectedZone
  List<TripGetResponse> get filteredTrips {
    if (selectedZone == "ทั้งหมด") return tripGetResponses;
    return tripGetResponses
        .where(
          (trip) =>
              destinationZoneValues.reverse[trip.destinationZone] ==
              selectedZone,
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('รายการทริป'),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(cid: widget.cid),
                  ),
                );
              } else if (value == 'logout') {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(child: Text('ข้อมุลส่วนตัว'), value: 'profile'),
              PopupMenuItem(child: Text('ออกจากระบบ'), value: 'logout'),
            ],
          ),
        ],
      ),
      body:
          // load data from API
          FutureBuilder(
            future: loadData,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                // Waiting
                return const Center(child: CircularProgressIndicator());
              }

              // Done
              return Column(
                children: [
                  // ปุ่มเมนูแนวนอน
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        buildFilterButton("ทั้งหมด"),
                        buildFilterButton("เอเชีย"),
                        buildFilterButton("ยุโรป"),
                        buildFilterButton("อาเซียน"),
                        buildFilterButton("ประเทศไทย"),
                      ],
                    ),
                  ),

                  // รายการทริป
                  Expanded(
                    child: ListView(
                      children: filteredTrips.map((trip) {
                        return Card(
                          color: const Color(0xFFF7F2FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  trip.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        trip.coverimage,
                                        width: 100,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Container(
                                                width: 100,
                                                height: 100,
                                                color: Colors.grey[300],
                                                child: const Icon(
                                                  Icons.image_not_supported,
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            trip.country,
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                          Text(
                                            "ระยะเวลา ${trip.duration} วัน",
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                          Text(
                                            "ราคา ${trip.price} บาท",
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                          FilledButton(
                                            onPressed: () => gotoTrip(trip.idx),
                                            child: Text("รายละเอียดเพิ่มเติม"),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),
    );
  }

  void gotoTrip(int id) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TripPage(idx: id)),
    );
  }

  // ฟังก์ชันสร้างปุ่มกรอง
  Widget buildFilterButton(String zoneName) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: FilledButton(
        onPressed: () {
          setState(() {
            selectedZone = zoneName;
          });
        },
        child: Text(zoneName),
      ),
    );
  }

  Future<void> loadDataAsync() async {
    var config = await Configuration.getConfig();
    url = config['apiEndpoint'];
    var res = await http.get(Uri.parse('$url/trips'));
    log(res.body);
    tripGetResponses = tripGetResponseFromJson(res.body);
    log(tripGetResponses.length.toString());
  }

  getTrips() async {
    var res = await http.get(Uri.parse('$url/trips'));
    log(res.body);
    setState(() {
      tripGetResponses = tripGetResponseFromJson(res.body);
    });
    log(tripGetResponses.length.toString());
  }
}

