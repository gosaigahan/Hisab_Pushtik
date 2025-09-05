import 'package:flutter/material.dart';

import 'HomeScreen.dart';
import 'You_Got_S.dart';
import 'You_gave_S.dart';
class Suppliers_Detail_history extends StatelessWidget {
  const Suppliers_Detail_history({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Suppliers_Detail_history_2(),
    );
  }
}
class Suppliers_Detail_history_2 extends StatefulWidget {
  const Suppliers_Detail_history_2({Key? key}) : super(key: key);

  @override
  State<Suppliers_Detail_history_2> createState() => _Suppliers_Detail_history_2State();
}

class _Suppliers_Detail_history_2State extends State<Suppliers_Detail_history_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0XffA8480B),
        leading: IconButton(onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>HomeScreen()));
        }, icon: Icon(Icons.arrow_back_ios_new)),
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Color(0XffF3F3F3),
                child: Text('jg',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Jitendra gohil',style: TextStyle(fontFamily: 'Urbanist',fontSize: 17,fontWeight: FontWeight.w500),),
                Text('Last update at 5 minutes ago',style: TextStyle(fontFamily: 'Urbanist',fontSize: 12),),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.call)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Color(0XffA8480B),
              child: Column(
                children: [
                  SizedBox(height: 15,),
                  Container(
                    height: 109,
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Colors.white,
                        border: Border.all(
                          color: Color(0XffCCDFF2),
                        )
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text('Total purchase for ',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontWeight: FontWeight.w500),),
                              Text('August',style: TextStyle(color: Color(0Xff141717),fontSize: 12,fontWeight: FontWeight.w500),),
                            ],
                          ),
                          SizedBox(height: 3,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Text('₹',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w700,fontFamily: 'Arial'),)
                                ],
                              ),
                              SizedBox(width: 5,),
                              Column(

                                children: [
                                  Text('2000',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700,fontFamily: 'Arial',color: Color(0Xff3D3D3D)),)
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 11,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('You’ll Give',style: TextStyle(color: Color(0Xff34A853),fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
                              Text('₹12',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w700,fontFamily: 'Urbanist'),),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Image.asset('assets/pdf.png',scale: 4,),

                        Text('Report',style: TextStyle(fontFamily: 'Urbanist',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0Xff3D3D3D)),)
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset('assets/Group 51.png',color: Color(0XffD9D9D9),),
                        SizedBox(height: 4,),
                        Text('Payment',style: TextStyle(fontFamily: 'Urbanist',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0XffD9D9D9)),)
                      ],
                    ),
                    SizedBox(width: 65,),
                    SizedBox(width: 65,),

                  ],
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.symmetric(vertical:15),
                color: Color(0XffFFFFFF),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('24 aug 22 - Today',style: TextStyle(fontSize: 10,fontFamily: 'Urbanist',color: Color(0Xff3D3D3D)),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('ENTRIES',style: TextStyle(fontSize: 8,fontFamily: 'Urbanist',color: Color(0Xff8391A1),fontWeight: FontWeight.w600),),
                  Row(
                    children: [
                      SizedBox(width: 70,child: Center(child: Text('YOU GAVE',style: TextStyle(fontSize: 8,fontFamily: 'Urbanist',color: Color(0Xff8391A1),fontWeight: FontWeight.w600),))),
                      Container(width: 70,child: Center(child: Text('YOU GOT',style: TextStyle(fontSize: 8,fontFamily: 'Urbanist',color: Color(0Xff8391A1),fontWeight: FontWeight.w600),))),
                    ],
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              primary: false,
              padding: EdgeInsets.all(5),
              itemCount: 2,
              itemBuilder: (context,index)=>GetTrantion(),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.symmetric(vertical:15),
                color: Color(0XffFFFFFF),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('23 aug 22 - 1 Day ago',style: TextStyle(fontSize: 10,fontFamily: 'Urbanist',color: Color(0Xff3D3D3D)),),
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              primary: false,
              padding: EdgeInsets.all(5),
              itemCount: 5,
              itemBuilder: (context,index)=>GetTrantion(),
            ),
            SizedBox(height: 70,)
          ],
        ),
      ),
      bottomSheet: Container(
        color: Color(0XffFFFFFF),
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Color(0XffEA4335),

              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(

                  shadowColor: Colors.transparent,),
                onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>You_gave_S()));
                },
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      'PURCHASE',
                      style: TextStyle(
                          fontSize: 15,
                          color: const Color(0xffffffff),
                          fontWeight: FontWeight.w600
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10,),
            Container(
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Color(0Xff34A853),

              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(

                  shadowColor: Colors.transparent,),
                onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>You_Got_S()));
                },
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      ' PAYMENT ',
                      style: TextStyle(
                          fontSize: 15,
                          color: const Color(0xffffffff),
                          fontWeight: FontWeight.w600
                      ),
                      textAlign: TextAlign.center,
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
GetTrantion(){
  return Column(
    children: [
      Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('24 Aug 22 - 11:40 PM',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
                      SizedBox(height: 6,),
                      Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: Colors.green[50],
                          ),
                          child: Text('Balance ₹ 72',style: TextStyle(color: Color(0Xff3D3D3D),fontSize: 10,fontFamily: 'Urbanist'),)),
                    ],
                  ),
                )
              ],
            ),
            Row(
              children: [
                Container(
                  width: 70,
                  height: 60,
                  color: Colors.red[50],
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text('       ',style: TextStyle(color: Colors.red[100],fontSize: 20,fontWeight: FontWeight.w700),),
                  ),
                ),
                SizedBox(width: 10,),
                Container(
                    width: 70,
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text('₹12',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w700),),
                        ],
                      ),
                    )),
              ],
            )
          ],
        ),
      ),
      Container(
        margin: EdgeInsets.symmetric(vertical: 3),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('24 Aug 22 - 11:40 PM',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
                      SizedBox(height: 6,),
                      Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: Colors.red[50],
                          ),
                          child: Text('Balance ₹ 72',style: TextStyle(color: Color(0Xff3D3D3D),fontSize: 10,fontFamily: 'Urbanist'),)),
                    ],
                  ),
                )
              ],
            ),
            Row(

              children: [
                Container(
                  width: 70,
                  height: 60,
                  color: Colors.red[50],
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Center(child: Text('₹12',style: TextStyle(color: Color(0XffEA4335),fontSize: 20,fontWeight: FontWeight.w700),)),
                  ),
                ),
                SizedBox(width: 10,),
                Container(
                    width: 70,
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: Center(child: Text('   ',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w700),)),
                    )),
              ],
            )



            // ListTile(
            //   leading: CircleAvatar(
            //     radius: 18,
            //     backgroundColor: Color(0XffF3F3F3),
            //     child: Text('jg',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
            //   ),
            //   title: Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
            //   subtitle: Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
            // ),
            // Divider(color: Color(0XffD9D9D9),),
          ],
        ),
      ),
    ],
  );
}