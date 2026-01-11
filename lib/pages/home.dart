import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:package_del_app/service/shared_pref.dart';
import 'package:package_del_app/service/widget_support.dart';
import 'package:timelines_plus/timelines_plus.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? id;
  bool search = false;
  String? matchedAddress;
  int? matchedTrackerId;
  TextEditingController searchController = new TextEditingController();
  String currentAddress = "Fetching Location...";
  Position? currentPosition;
  Stream<Position>? positionStream;

  Future<void> getLiveLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    // Start listening to live location updates
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) async {
      // Reverse geocoding
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placemarks[0];

      setState(() {
        currentAddress =
            "${place.name}, ${place.locality}, ${place.administrativeArea}";
      });

      print("📍 Live Address -> $currentAddress");

      // OPTIONAL: update in Firestore
      if (id != null) {
        await FirebaseFirestore.instance.collection('users').doc(id).update({
          'live_address': currentAddress,
          'last_updated': FieldValue.serverTimestamp(),
        });
      }
    });
  }

  Future<String?> getMatchingField(String userTrackId) async {
    try {
      print("Searching for trackNumber: $userTrackId");
      print("User ID used: $id");

      var querysnapshot =
          await FirebaseFirestore.instance
              .collection("users")
              .doc(id)
              .collection("Order")
              .where('trackNumber', isEqualTo: userTrackId.trim())
              .get();

      print("Docs found: ${querysnapshot.docs.length}");

      if (querysnapshot.docs.isEmpty) return null;

      for (var doc in querysnapshot.docs) {
        var data = doc.data();
        matchedAddress = data['DropOffAddress'] ?? 'No address found';
        matchedTrackerId = data['tracker'];
        print("Matched Address: $matchedAddress, Tracker: $matchedTrackerId");
        return 'trackNumber';
      }
      return null;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    getLiveLocation();
    ontheload();
  }

  getthesharedpref() async {
    id = await SharedPrefHelper().getUserId();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpref();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 40.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Color(0xff6053f8),
                            size: 25,
                          ),
                          Text(
                            "Current Location",
                            style: AppWidget.SimpleTextfieldStyle(),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.0),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          currentAddress,
                          style: AppWidget.HeadLineTextfieldStyle(20),
                          textAlign: TextAlign.center,
                          softWrap: true,
                          maxLines: null,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.only(left: 20.0, right: 20.0),
                height: MediaQuery.of(context).size.height / 2.3,
                decoration: BoxDecoration(
                  color: Color(0xff6053f8),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Track your Shipment",
                      style: AppWidget.WhiteTextfieldStyle(20),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Please enter your tracking number",
                      style: AppWidget.differentWhiteTextfieldStyle(),
                    ),
                    SizedBox(height: 30),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 5.0,
                        horizontal: 10.0,
                      ),
                      margin: EdgeInsets.only(left: 20.0, right: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter track number",
                          hintStyle: AppWidget.HeadLineTextfieldStyle(18),
                          prefixIcon: Icon(
                            Icons.track_changes,
                            color: Colors.red,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              await getMatchingField(searchController.text);
                              setState(() {
                                search = true;
                              });
                              print(matchedAddress);
                              print(matchedTrackerId);
                            },
                            child: Icon(Icons.search),
                          ),
                        ),
                        style: TextStyle(color: Colors.black, fontSize: 20),
                      ),
                    ),
                    Spacer(),
                    Image.asset("assets/home.png", height: 200),
                  ],
                ),
              ),
              SizedBox(height: 20),
              search
                  ? matchedTrackerId == null
                      ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            "No tracking data found for this ID.",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                      : Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.all(10),
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          children: [
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Main Market",
                                  style: AppWidget.NormalTextfieldStyle(20),
                                ),
                              ],
                            ),
                            Divider(),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 4.0,
                                right: 4,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/parcel.png",
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                  ),
                                  Expanded(
                                    child: FixedTimeline.tileBuilder(
                                      builder: TimelineTileBuilder.connected(
                                        contentsAlign:
                                            ContentsAlign.alternating,
                                        connectionDirection:
                                            ConnectionDirection.before,
                                        itemCount: 5,
                                        contentsBuilder: (context, index) {
                                          return SizedBox(
                                            height: 65, // ✅ equal spacing
                                            child: Center(
                                              child: Text(
                                                _getStatusText(index),
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          );
                                        },
                                        indicatorBuilder: (_, index) {
                                          if (index <= matchedTrackerId!) {
                                            return DotIndicator(
                                              color: Color(0xff6053f8),
                                              child: Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            );
                                          } else {
                                            return OutlinedDotIndicator(
                                              borderWidth: 3,
                                              size: 20,
                                            );
                                          }
                                        },
                                        connectorBuilder:
                                            (_, index, ___) =>
                                                SolidLineConnector(
                                                  color:
                                                      index < matchedTrackerId!
                                                          ? Color(0xff6053f8)
                                                          : Colors.grey,
                                                ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      )
                  : Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 10.0,
                              top: 10,
                              bottom: 10,
                              right: 10,
                            ),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/delivery-truck.png",
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  children: [
                                    Text(
                                      "Order a Delivery",
                                      style: AppWidget.HeadLineTextfieldStyle(
                                        20.0,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.9,
                                      child: Text(
                                        "We'll pick it up and deliver it across town quickly and securly.",
                                        textAlign: TextAlign.center,
                                        style:
                                            AppWidget.slowSimpleTextfieldStyle(),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 10.0,
                              top: 10,
                              bottom: 10,
                              right: 10,
                            ),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/parcel.png",
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  children: [
                                    Text(
                                      "Track a delivery",
                                      style: AppWidget.HeadLineTextfieldStyle(
                                        20.0,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.9,
                                      child: Text(
                                        "Track your delivery in Real-Time from pickup to drop-off.",
                                        textAlign: TextAlign.center,
                                        style:
                                            AppWidget.slowSimpleTextfieldStyle(),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 10.0,
                              top: 10,
                              bottom: 10,
                              right: 10,
                            ),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/delivery_bike.png",
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  children: [
                                    Text(
                                      "Check delivery history",
                                      style: AppWidget.HeadLineTextfieldStyle(
                                        20.0,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.9,
                                      child: Text(
                                        "Check your delivery history anytime to view detail and stay organised.",
                                        textAlign: TextAlign.center,
                                        style:
                                            AppWidget.slowSimpleTextfieldStyle(),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _getStatusText(int index) {
    switch (index) {
      case 0:
        return "Driver on the way to pickup point";
      case 1:
        return "Driver has arrived to pickup point";
      case 2:
        return "Parcel collected";
      case 3:
        return "Driver on the way to Delivery destination";
      case 4:
        return "Parcel delivered";
      default:
        return "";
    }
  }
}
