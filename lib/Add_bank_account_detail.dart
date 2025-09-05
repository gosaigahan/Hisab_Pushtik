import 'package:flutter/material.dart';
import 'Send _Money.dart';

class Add_bank_account_detail extends StatelessWidget {
  const Add_bank_account_detail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Add_bank_account_detail_2(),
    );
  }
}

class Add_bank_account_detail_2 extends StatefulWidget {
  const Add_bank_account_detail_2({Key? key}) : super(key: key);

  @override
  State<Add_bank_account_detail_2> createState() =>
      _Add_bank_account_detail_2State();
}

class _Add_bank_account_detail_2State extends State<Add_bank_account_detail_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text(
            'Add Bank Account',
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                fontFamily: 'Urbanist'),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => Send_Money()));
            },
          )),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: 25,
                ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Account holder name",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                          // labelText: "user email",
                          )),
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "IFSC code",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                          // labelText: "user email",
                          )),
                ),
                SizedBox(
                  height: 15,
                ),
                TextFormField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Account number",
                        hintStyle: TextStyle(color: Color(0xff8391A1)),
                        fillColor: Color(0xFFEEEEEE),
                        filled: true
                        // labelText: "user email",
                        )),
                SizedBox(
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Confirm account number",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                          // labelText: "user email",
                          )),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XffA8480B),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shadowColor: Colors.transparent,
                  ),
                  onPressed: () {
                    // Navigator.of(context).push(MaterialPageRoute(builder: (context) => bottom_navbar()));
                  },
                  child: Center(
                    child: Text(
                      'Proceed',
                      style: TextStyle(
                          fontFamily: 'Urbanist',
                          fontSize: 15,
                          color: const Color(0xffffffff),
                          fontWeight: FontWeight.w600),
                    ),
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
