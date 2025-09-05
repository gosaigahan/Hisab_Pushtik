import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'HomeScreen_money.dart';
import 'Order_QR_Code.dart';
class KYC_3 extends StatelessWidget {
  const KYC_3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: KYC_3_1(),
    );
  }
}
class KYC_3_1 extends StatefulWidget {
  const KYC_3_1({Key? key}) : super(key: key);

  @override
  State<KYC_3_1> createState() => _KYC_3_1State();
}

class _KYC_3_1State extends State<KYC_3_1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text('KYC Verification',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen_money()));
            },
          )
      ),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffA8480B),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffA8480B),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffA8480B),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30,),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0XffFFFFFF),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Upload selfie',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w600,fontSize: 17,fontFamily: 'Urbanist'),),
                    SizedBox(height: 10,),
                    Text('Open your frount Camera take your face photo make sure your face  is visible proper',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Center(child: Text('Selfie',style: TextStyle(color: Color(0Xff363636),fontSize: 10,fontFamily: 'Raleway'),)),
                    ),
                    Center(
                      child: DottedBorder(

                          child: Container(
                            height: 163,
                            width: 163,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 30,horizontal: 10),
                              child: Image.asset('assets/camera.png'),
                            ),
                          )
                      ),
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              )
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Color(0XffA8480B),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: Colors.transparent,
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Order_QR_Code()));
                },
                child: Center(
                  child: Text(
                    'VERIFY',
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
    );
  }
}
