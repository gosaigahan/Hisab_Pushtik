import 'package:flutter/material.dart';
import 'KYC_1.dart';
import 'Request_Money.dart';
import 'Send _Money.dart';
class HomeScreen_money extends StatelessWidget {
  const HomeScreen_money({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen_money2(),
    );
  }
}
class HomeScreen_money2 extends StatefulWidget {
  const HomeScreen_money2({Key? key}) : super(key: key);

  @override
  State<HomeScreen_money2> createState() => _HomeScreen_money2State();
}

class _HomeScreen_money2State extends State<HomeScreen_money2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XffA8480B),
        elevation: 0,
        title: Text('Business name show here',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
      ),
      body: Column(
        children: [
          Container(
            color: Color(0XffA8480B),
            child: Column(
              children: [
                SizedBox(height: 15,),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                      border: Border.all(
                        color: Color(0XffCCDFF2),
                      )
                  ),
                  child:ListTile(
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0XffF3F3F3),
                    ),
                    title: Text('Complete your KYC',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20,color: Color(0Xff2B3448),fontFamily: 'Urbanist'),),
                    subtitle: Text('Unlock QR and other Benefits',style: TextStyle(fontSize: 15,color: Color(0Xff8391A1),fontFamily: 'Urbanist'),),
                  ),
                ),
                SizedBox(height: 15,),
              ],
            ),
          ),
          Container(
            height: 55,
            color: Color(0XffA8480B),

          ),
          Baseline(

            baseline: -17,
            baselineType: TextBaseline.ideographic,
            child: Container(

              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                  color: Color(0XffFFFFFF),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black12,
                    ),
                  ]
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 15,bottom: 10,right: 15,left: 15),

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Payment History',style: TextStyle(color: Color(0Xff3D3D3D),fontFamily: 'Urbanist',fontSize: 15,fontWeight: FontWeight.w500),),
                    Text('₹ 2000',style: TextStyle(color: Color(0Xff3D3D3D),fontFamily: 'Urbanist',fontSize: 30,fontWeight: FontWeight.w600),),
                    SizedBox(height: 10,),
                    Text('Callected from 1 payments',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 13,fontWeight: FontWeight.w500),),
                    //Divider(color: Color(0XffD9D9D9),),
                    // GestureDetector(
                    //     onTap: (){
                    //       // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Report_of_customer()));
                    //     },
                    //     child: Padding(
                    //       padding: const EdgeInsets.only(bottom: 8.0),
                    //       child: Text('VIEW REPORT >',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w700,fontSize: 15),),
                    //     ))
                  ],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Request_Money()));
                },
                child: Container(
                  //margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 1,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20,0,20,0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0XffE8C3A7),
                            child: Image.asset('assets/Group 9435.png',scale: 0.8,),
                          ),
                        ),
                        Text('Request \n Money',textAlign: TextAlign.center,style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,fontWeight: FontWeight.w500,color: Color(0Xff3D3D3D)),),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15,),
              GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Send_Money()));
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  padding: EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 1,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20,0,20,0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0XffE8C3A7),
                            child: Image.asset('assets/Group 9434.png',scale: 0.8,),
                          ),
                        ),
                        Text('Send \n Money',textAlign: TextAlign.center,style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,fontWeight: FontWeight.w500,color: Color(0Xff3D3D3D)),),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>KYC_1()));
            },
            child: Container(
              // margin: EdgeInsets.symmetric(vertical: 10),margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                  color: Color(0XffFFFFFF),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 1,
                      color: Colors.black12,
                    ),
                  ]
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20,0,20,0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0XffE8C3A7),
                        child: Image.asset('assets/ci_qr-code.png',scale: 0.8,),
                      ),
                    ),
                    Text('Send \n Money',textAlign: TextAlign.center,style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,fontWeight: FontWeight.w500,color: Color(0Xff3D3D3D)),),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}