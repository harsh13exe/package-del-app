import 'package:flutter/material.dart';
import 'package:package_del_app/service/constant.dart';
import 'package:package_del_app/service/database.dart';
import 'package:package_del_app/service/shared_pref.dart';
import 'package:package_del_app/service/widget_support.dart';
import 'package:random_string/random_string.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class Post extends StatefulWidget {
  const Post({super.key});

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> {
  TextEditingController pickupaddress = new TextEditingController();
  TextEditingController pickupname = new TextEditingController();
  TextEditingController pickupphone = new TextEditingController();
  TextEditingController dropoffaddress = new TextEditingController();
  TextEditingController dropoffname = new TextEditingController();
  TextEditingController dropoffphone = new TextEditingController();
  String? email, id;
  getthesharedpref() async {
    email = await SharedPrefHelper().getUserEmail();
    id = await SharedPrefHelper().getUserId();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpref();
    setState(() {});
  }

  late Razorpay _razorpay;
  int total = 0;
  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void openCheckout(String amount, String email) {
    var options = {
      'key': secretkey,
      'amount': int.parse(amount),
      'name': 'Package Delivery App',
      'description': 'Payment for your order',
      'prefill': {'email': email},
      'external': {
        'wallets': ['paytm'],
      },
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    String tracknumber = randomAlphaNumeric(10);
    String orderId = randomAlphaNumeric(10);
    Map<String, dynamic> userOrderMap = {
      'Pickupaddress': pickupaddress.text,
      'PickupUserName': pickupname.text,
      'PickupPhone': pickupphone.text,
      'DropOffAddress': dropoffaddress.text,
      'DropOffName': dropoffname.text,
      'DropOffPhone': dropoffphone.text,
      'OrderId': orderId,
      'trackNumber': tracknumber,
      'tracker': -1,
      'UserId': id,
    };
    await DatabaseMethod().addUserOrder(userOrderMap, id!, orderId);
    await DatabaseMethod().addAdminOrder(userOrderMap, orderId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(
          "Order Placed Successfully!",
          style: AppWidget.WhiteTextfieldStyle(20),
        ),
      ),
    );
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment Failure :${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("External Wallet Selected: ${response.walletName}"),
      ),
    );
  }

  @override
  void initState() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    ontheload();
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
            Center(
              child: Text(
                "Add Package",
                style: AppWidget.WhiteTextfieldStyle(24),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                width: MediaQuery.of(context).size.width,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          "assets/deliverytruck.png",
                          height: 200,
                          width: 200,
                          fit: BoxFit.cover,
                        ),
                      ),

                      SizedBox(height: 40),
                      Container(
                        margin: EdgeInsets.only(right: 20),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black45, width: 2.0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pick up details",
                              style: AppWidget.NormalTextfieldStyle(24),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: pickupaddress,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter pick-up Address",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.person,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: pickupname,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter User Name",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.phone,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: pickupphone,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter Phone number",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40),
                      Container(
                        margin: EdgeInsets.only(right: 20),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black45, width: 2.0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Drop-Off details",
                              style: AppWidget.NormalTextfieldStyle(24),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: dropoffaddress,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter rop-off Address",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.person,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: dropoffname,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter User Name",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(
                                  Icons.phone,
                                  color: Color(0xff6053f8),
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: dropoffphone,
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black26,
                                        ),
                                      ),
                                      hintText: "Enter Phone number",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        padding: EdgeInsets.only(left: 30, top: 10, bottom: 10),
                        margin: EdgeInsets.only(right: 20),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black45, width: 2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Total Price",
                                  style: AppWidget.NormalTextfieldStyle(19),
                                ),
                                Text(
                                  "\u20B95",
                                  style: AppWidget.HeadLineTextfieldStyle(28),
                                ),
                              ],
                            ),
                            SizedBox(width: 20),
                            GestureDetector(
                              onTap: () {
                                if (pickupaddress.text != "" &&
                                    pickupname.text != "" &&
                                    pickupname.text != "") {
                                  openCheckout("500", email!);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Please Fill the Complete Details",
                                        style: AppWidget.WhiteTextfieldStyle(
                                          20,
                                        ),
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 2.3,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Color(0xff6053f8),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    "Place Order",
                                    style: AppWidget.WhiteTextfieldStyle(20),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
