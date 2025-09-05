import 'package:flutter/material.dart';
import 'HomeScreen_money.dart';

//import 'HomeScreen_money.dart';
class Order_QR_Code extends StatelessWidget {
  const Order_QR_Code({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Order_QR_Code_2(),
    );
  }
}
class Order_QR_Code_2 extends StatefulWidget {
  const Order_QR_Code_2({Key? key}) : super(key: key);

  @override
  State<Order_QR_Code_2> createState() => _Order_QR_Code_2State();
}

class _Order_QR_Code_2State extends State<Order_QR_Code_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text('Order QR Code',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen_money()));
            },
          )
      ),
      body: Column(

        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height*0.2,

          ),
          Center(child: Image.asset('assets/qrcode 1.png')),
          SizedBox(
              height: MediaQuery.of(context).size.height*0.13
          ),
          Container(

            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Color(0XffA8480B)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Order FREE QR code',style: TextStyle(fontFamily: 'Urbanist',fontSize: 17,fontWeight: FontWeight.w600,color: Colors.white),),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0,right: 8,bottom: 8),
                  child: Text('Get it delivered to your doorstep',style: TextStyle(fontFamily: 'Urbanist',fontSize: 12,fontWeight: FontWeight.w400,color: Colors.white),),
                ),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Color(0XffFFFFFF),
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
                        'PLACE ORDER',
                        style: TextStyle(
                            fontFamily: 'Urbanist',
                            fontSize: 15,
                            color: const Color(0xffA8480B),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      bottomSheet: Container(
        color: Color(0XffFFFFFF),
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
        width: double.infinity,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  blurRadius: 1,
                  color: Colors.black12,
                )
              ]
          ),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 3,
                    color: Colors.black12,
                  )
                ]
            ),
            child: Row(
              children: [
                Container(
                    decoration: BoxDecoration(
                        color:Color(0XffA8480B),
                        borderRadius: BorderRadius.circular(3)),
                    height: 48,width:48,child: Center(child: Icon(Icons.download,color: Color(0XffFFFFFF),))),
                Expanded(
                  child: Container(
                      decoration: BoxDecoration(
                          color:Color(0XffFFFFFF),
                          borderRadius: BorderRadius.circular(3)
                      ),
                      height:48,child: Center(child: Text('Download QR',style: TextStyle(color: Color(0XffA8480B),fontFamily: 'Urbanist',fontWeight: FontWeight.w600,fontSize: 15),))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}