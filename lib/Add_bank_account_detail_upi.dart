import 'package:flutter/material.dart';

import 'Send _Money.dart';

class Add_bank_account_detail_upi extends StatelessWidget {
  const Add_bank_account_detail_upi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Add_bank_account_detail_upi_2(),
    );
  }
}
class Add_bank_account_detail_upi_2 extends StatefulWidget {
  const Add_bank_account_detail_upi_2({Key? key}) : super(key: key);

  @override
  State<Add_bank_account_detail_upi_2> createState() => _Add_bank_account_detail_upi_2State();
}

class _Add_bank_account_detail_upi_2State extends State<Add_bank_account_detail_upi_2> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text('UPI ID',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Send_Money()));
            },
          )
      ),
      body:  Stack(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            child: Column(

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
                          hintText: "UPI ID",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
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
                          hintText: "Name(Optional)",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(

              margin: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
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
          SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}