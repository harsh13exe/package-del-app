import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:package_del_app/service/database.dart';
import 'package:package_del_app/service/widget_support.dart';

class OrderAdmin extends StatefulWidget {
  const OrderAdmin({super.key});

  @override
  State<OrderAdmin> createState() => _OrderAdminState();
}

class _OrderAdminState extends State<OrderAdmin> {
  Stream? OrderStream;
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
                return ds['tracker'] == 4
                    ? Container()
                    : Material(
                      elevation: 3.0,
                      borderRadius: BorderRadius.circular(25),
                      child: Container(
                        padding: EdgeInsets.only(left: 20),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20),
                            Center(
                              child: Image.asset(
                                "assets/parcel.png",
                                height: 150,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Drop-Off Details :",
                              style: AppWidget.HeadLineTextfieldStyle(20),
                            ),
                            Text(
                              "Address : " + ds["DropOffAddress"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            Text(
                              "Name : " + ds["DropOffName"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            Text(
                              "Phone : " + ds["DropOffPhone"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Pick-Up Details :",
                              style: AppWidget.HeadLineTextfieldStyle(20),
                            ),
                            Text(
                              "Address : " + ds["Pickupaddress"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            Text(
                              "Name : " + ds["PickupUserName"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            Text(
                              "Phone : " + ds["PickupPhone"],
                              style: AppWidget.NormalTextfieldStyle(18),
                            ),
                            SizedBox(height: 20),
                            ds["tracker"] >= 0
                                ? Material(
                                  elevation: 3,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      bottom: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.done,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              2,
                                          child: Text(
                                            "Driver On the Way to pickup point",
                                            textAlign: TextAlign.center,
                                            style:
                                                AppWidget.WhiteTextfieldStyle(
                                                  20,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : GestureDetector(
                                  onTap: () async {
                                    if (ds["tracker"] == -1) {
                                      int updatetracker = ds["tracker"];
                                      updatetracker += 1;
                                      await DatabaseMethod().updateAdminTracker(
                                        ds.id,
                                        updatetracker,
                                      );
                                      await DatabaseMethod().updateUserTracker(
                                        ds["UserId"],
                                        updatetracker,
                                        ds["OrderId"],
                                      );
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.5,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Driver On the Way to pickup point",
                                          textAlign: TextAlign.center,
                                          style: AppWidget.WhiteTextfieldStyle(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(height: 20),
                            ds["tracker"] >= 1
                                ? Material(
                                  elevation: 3,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      bottom: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.done,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              2,
                                          child: Text(
                                            "Driver has arrived to pickup point",
                                            textAlign: TextAlign.center,
                                            style:
                                                AppWidget.WhiteTextfieldStyle(
                                                  20,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : GestureDetector(
                                  onTap: () async {
                                    if (ds["tracker"] == 0) {
                                      int updatetracker = ds["tracker"];
                                      updatetracker += 1;
                                      await DatabaseMethod().updateAdminTracker(
                                        ds.id,
                                        updatetracker,
                                      );
                                      await DatabaseMethod().updateUserTracker(
                                        ds["UserId"],
                                        updatetracker,
                                        ds["OrderId"],
                                      );
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.5,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Driver has arrived to pickup point",
                                          textAlign: TextAlign.center,
                                          style: AppWidget.WhiteTextfieldStyle(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(height: 20),
                            ds["tracker"] >= 2
                                ? Material(
                                  elevation: 3,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      bottom: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.done,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              2,
                                          child: Text(
                                            "Parcel collected",
                                            textAlign: TextAlign.center,
                                            style:
                                                AppWidget.WhiteTextfieldStyle(
                                                  20,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : GestureDetector(
                                  onTap: () async {
                                    if (ds["tracker"] == 1) {
                                      int updatetracker = ds["tracker"];
                                      updatetracker += 1;
                                      await DatabaseMethod().updateAdminTracker(
                                        ds.id,
                                        updatetracker,
                                      );
                                      await DatabaseMethod().updateUserTracker(
                                        ds["UserId"],
                                        updatetracker,
                                        ds["OrderId"],
                                      );
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.5,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Parcel collected",
                                          textAlign: TextAlign.center,
                                          style: AppWidget.WhiteTextfieldStyle(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(height: 20),
                            ds["tracker"] >= 3
                                ? Material(
                                  elevation: 3,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      bottom: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.done,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              2,
                                          child: Text(
                                            "Driver on the way to Delivery destination",
                                            textAlign: TextAlign.center,
                                            style:
                                                AppWidget.WhiteTextfieldStyle(
                                                  20,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : GestureDetector(
                                  onTap: () async {
                                    if (ds["tracker"] == 2) {
                                      int updatetracker = ds["tracker"];
                                      updatetracker += 1;
                                      await DatabaseMethod().updateAdminTracker(
                                        ds.id,
                                        updatetracker,
                                      );
                                      await DatabaseMethod().updateUserTracker(
                                        ds["UserId"],
                                        updatetracker,
                                        ds["OrderId"],
                                      );
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.5,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Driver on the way to Delivery destination",
                                          textAlign: TextAlign.center,
                                          style: AppWidget.WhiteTextfieldStyle(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(height: 20),
                            ds["tracker"] >= 4
                                ? Material(
                                  elevation: 3,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                      top: 10,
                                      bottom: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.done,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              2,
                                          child: Text(
                                            "Parcel delivered",
                                            textAlign: TextAlign.center,
                                            style:
                                                AppWidget.WhiteTextfieldStyle(
                                                  20,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : GestureDetector(
                                  onTap: () async {
                                    if (ds["tracker"] == 3) {
                                      int updatetracker = ds["tracker"];
                                      updatetracker += 1;
                                      await DatabaseMethod().updateAdminTracker(
                                        ds.id,
                                        updatetracker,
                                      );
                                      await DatabaseMethod().updateUserTracker(
                                        ds["UserId"],
                                        updatetracker,
                                        ds["OrderId"],
                                      );
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      width:
                                          MediaQuery.of(context).size.width /
                                          1.5,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Parcel delivered",
                                          textAlign: TextAlign.center,
                                          style: AppWidget.WhiteTextfieldStyle(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    );
              },
            )
            : Container();
      },
    );
  }

  getontheload() async {
    OrderStream = await DatabaseMethod().getAdminOrders();
    setState(() {});
  }

  @override
  void initState() {
    getontheload();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6053f8),
      body: Container(
        margin: EdgeInsets.only(top: 40),
        child: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(5),
                      child: Icon(Icons.arrow_back, size: 30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width / 6),
                  Center(
                    child: Center(
                      child: Text(
                        "Order Page",
                        style: AppWidget.WhiteTextfieldStyle(30),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(left: 20, right: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Container(height: 500, child: allOrder()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
