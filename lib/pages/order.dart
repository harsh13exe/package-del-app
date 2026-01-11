import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:package_del_app/service/database.dart';
import 'package:package_del_app/service/shared_pref.dart';
import 'package:package_del_app/service/widget_support.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelines_plus/timelines_plus.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String? id;
  bool curr = true, past = false;
  int _currentStep = 0;
  Stream? OrderStream;
  getontheload() async {
    id = await SharedPrefHelper().getUserId();
    OrderStream = await DatabaseMethod().getUserOrders(id!);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getontheload();
  }

  Widget allOrder() {
    return StreamBuilder(
      stream: OrderStream,
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: snapshot.data.docs.length,
              itemBuilder: (context, index) {
                DocumentSnapshot ds = snapshot.data.docs[index];
                _currentStep = ds['tracker'];
                return ds['tracker'] == 4
                    ? Container()
                    : Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Material(
                        elevation: 3,
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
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
                                            if (index <= _currentStep) {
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
                                                        index < _currentStep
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
                        ),
                      ),
                    );
              },
            )
            : Container();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6053f8),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.only(top: 40),
          child: Column(
            children: [
              SizedBox(height: 20),
              Center(
                child: Text("Orders", style: AppWidget.WhiteTextfieldStyle(24)),
              ),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          curr
                              ? Material(
                                elevation: 3.0,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black45,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        "assets/currentorder.png",
                                        height: 150,
                                        width: 150,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Current\nOrders",
                                        style: AppWidget.HeadLineTextfieldStyle(
                                          25.0,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              : GestureDetector(
                                onTap: () async {
                                  curr = true;
                                  past = false;
                                  OrderStream = await DatabaseMethod()
                                      .getUserOrders(id!);
                                  setState(() {});
                                },
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black45,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        "assets/currentorder.png",
                                        height: 130,
                                        width: 130,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Current\nOrders",
                                        style: AppWidget.NormalTextfieldStyle(
                                          24,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          past
                              ? Material(
                                elevation: 3.0,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black45,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        "assets/delivery-man.png",
                                        height: 150,
                                        width: 150,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Past\nOrders",
                                        style: AppWidget.HeadLineTextfieldStyle(
                                          25.0,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              : GestureDetector(
                                onTap: () async {
                                  curr = false;
                                  past = true;
                                  OrderStream = await DatabaseMethod()
                                      .getUserPastOrders(id!);
                                  setState(() {});
                                },
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black45,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        "assets/delivery-man.png",
                                        height: 130,
                                        width: 130,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Past\nOrders",
                                        style: AppWidget.NormalTextfieldStyle(
                                          24,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Container(
                        height: MediaQuery.of(context).size.height / 2.4,
                        child: allOrder(),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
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
