import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:package_del_app/service/database.dart';
import 'package:package_del_app/service/widget_support.dart';

class ManagerUser extends StatefulWidget {
  const ManagerUser({super.key});

  @override
  State<ManagerUser> createState() => _ManagerUserState();
}

class _ManagerUserState extends State<ManagerUser> {
  Stream? userStream;
  getontheload() async {
    userStream = await DatabaseMethod().getAllUser();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getontheload();
  }

  Widget allUser() {
    return StreamBuilder(
      stream: userStream,
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: snapshot.data.docs.length,
              itemBuilder: (context, index) {
                DocumentSnapshot ds = snapshot.data.docs[index];
                return Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.only(left: 30, right: 30, bottom: 20),
                  decoration: BoxDecoration(
                    color: Color(0xFFececf8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 10),
                        child: ClipRRect(
                          child: Image.asset(
                            'assets/profile.png',
                            height: 90,
                            width: 90,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.person, color: Color(0xff6053f8)),
                              SizedBox(width: 10),
                              Text(
                                ds['Name'],
                                style: AppWidget.NormalTextfieldStyle(20),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.mail, color: Color(0xff6053f8)),
                              SizedBox(width: 10),
                              Container(
                                width: MediaQuery.of(context).size.width / 2.5,
                                child: Text(
                                  ds['Email'],
                                  style: AppWidget.NormalTextfieldStyle(15),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          GestureDetector(
                            onTap: () async {
                              await DatabaseMethod().deleteUser(ds.id);
                            },
                            child: Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Remove',
                                style: AppWidget.WhiteTextfieldStyle(15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
      body: Container(
        margin: EdgeInsets.only(top: 40),
        child: Column(
          children: [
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
                  SizedBox(width: MediaQuery.of(context).size.width / 7),
                  Center(
                    child: Center(
                      child: Text(
                        "Manager Users",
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
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [SizedBox(height: 30), Expanded(child: allUser())],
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
