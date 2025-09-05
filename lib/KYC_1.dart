import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'HomeScreen_money.dart';
import 'KYC_2.dart';
class KYC_1 extends StatelessWidget {
  const KYC_1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: KYC_1_2(),
    );
  }
}
class KYC_1_2 extends StatefulWidget {
  const KYC_1_2({Key? key}) : super(key: key);

  @override
  State<KYC_1_2> createState() => _KYC_1_2State();
}

class _KYC_1_2State extends State<KYC_1_2> {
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
                      color: Color(0XffE8C3A7),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffE8C3A7),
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
                    Text('PAN Card',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w600,fontSize: 17,fontFamily: 'Urbanist'),),
                    SizedBox(height: 10,),
                    Text('Plese upload your original PAN card',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Center(child: Text('Front',style: TextStyle(color: Color(0Xff363636),fontSize: 10,fontFamily: 'Raleway'),)),
                    ),
                    Center(
                      child: DottedBorder(
                        // borderType: BorderType.RRect,
                        // radius:  Radius.circular(10),
                        // dashPattern: const [10, 10],
                        // color: const Color(0XffA8480B),
                        // strokeWidth: 2,
                        child: Container(
                          height: 97,
                          width: 163,
                          color: Colors.white,
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
                            child: Image.asset(
                              'assets/uplode.png',
                              fit: BoxFit.contain, // ✅ ensures scaling properly
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFFEEEEEE),
                      ),
                      child: TextFormField(
                        obscureText: true,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter your PAN number",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true,
                        ),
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
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => KYC_2()));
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
