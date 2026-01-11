import 'package:flutter/material.dart';
import 'package:package_del_app/Admin/manager_user.dart';
import 'package:package_del_app/Admin/order_admin.dart';
import 'package:package_del_app/pages/home.dart';
import 'package:package_del_app/pages/order.dart';
import 'package:package_del_app/service/widget_support.dart';

class HomeAdmin extends StatefulWidget {
  const HomeAdmin({super.key});

  @override
  State<HomeAdmin> createState() => _HomeAdminState();
}

class _HomeAdminState extends State<HomeAdmin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            SizedBox(height: 30),
            Center(
              child: Text(
                "Home Admin",
                style: AppWidget.WhiteTextfieldStyle(30),
              ),
            ),
            SizedBox(height: 30),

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
                child: Container(
                  padding: EdgeInsets.only(left: 30, right: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 200),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(width: 3),
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Row(
                          children: [
                            Image.asset(
                              'assets/parcel.png',
                              height: 120,
                              width: 120,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width / 4,
                              child: Center(
                                child: Text(
                                  'Manage Orders',
                                  style: AppWidget.HeadLineTextfieldStyle(25),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 6,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => OrderAdmin(),
                                  ),
                                );
                              },
                              child: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 50),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(width: 3),
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Row(
                          children: [
                            SizedBox(width: 5),
                            Image.asset(
                              'assets/admin.png',
                              height: 120,
                              width: 120,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width / 4,
                              child: Center(
                                child: Text(
                                  'Manage Users',
                                  style: AppWidget.HeadLineTextfieldStyle(25),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 6,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ManagerUser(),
                                  ),
                                );
                              },
                              child: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Color(0xff6053f8),
    );
  }
}
