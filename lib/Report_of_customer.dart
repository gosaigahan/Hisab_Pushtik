import 'package:flutter/material.dart';

import 'HomeScreen.dart';
class Report_of_customer extends StatelessWidget {
  const Report_of_customer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Report_of_customer_2(),
    );
  }
}
class Report_of_customer_2 extends StatefulWidget {
  const Report_of_customer_2({Key? key}) : super(key: key);

  @override
  State<Report_of_customer_2> createState() => _Report_of_customer_2State();
}

class _Report_of_customer_2State extends State<Report_of_customer_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0XffA8480B),
        leading: IconButton(onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>HomeScreen()));
        }, icon: Icon(Icons.arrow_back_ios_new)),
        title: Text('View Report',style: TextStyle(color: Color(0XffFFFFFF),fontSize: 20,fontWeight: FontWeight.w600),),
      ),
      body: Column(
        children: [
          Container(
            color: Color(0XffA8480B),
            child: Column(
              children: [
                Container(
                  color: Color(0XffFFFFFF),
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 25,),
                            Image.asset('assets/Group.png'),
                            SizedBox(width: 10,),
                            Text('24 Aug 22',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Color(0Xff2B3448)),),
                          ],
                        ),
                        Row(
                          children: [

                            Image.asset('assets/Group.png'),
                            SizedBox(width: 10,),
                            Text('End Date',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Color(0Xff2B3448)),),
                            SizedBox(width: 25,),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 48,
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                      border: Border.all(
                        color: Color(0XffCCDFF2),
                      )
                  ),
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search,color: Color(0XffBBBBBB),),
                      fillColor: Colors.white,
                      hintStyle: TextStyle(fontSize: 16,color: Color(0XffBBBBBB)),
                      hintText: 'Search Customer',
                      border: InputBorder.none,
                      // border: OutlineInputBorder(
                      //   borderSide: BorderSide(
                      //     color: Color(0XffCCDFF2),
                      //   )
                      // )
                    ),
                  ),
                ),
                SizedBox(height: 15,),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                ),
              ]
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('New Balance',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),),
                    Text('₹90',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Color(0Xff34A853)),)
                  ],
                ),
                Divider(color: Color(0XffD9D9D9),),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('TOTAL',style: TextStyle(color: Color(0Xff8391A1),fontSize: 8,fontWeight: FontWeight.w600),),
                        SizedBox(height: 3,),
                        Text('7 Entries',style: TextStyle(color: Color(0Xff141717),fontSize: 15,fontWeight: FontWeight.w500),),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('YOU GAVE',style: TextStyle(color: Color(0Xff8391A1),fontSize: 8,fontWeight: FontWeight.w600),),
                              SizedBox(height: 3,),
                              Text('₹ 106',style: TextStyle(color: Color(0XffEA4335),fontSize: 20,fontWeight: FontWeight.w700),),
                            ],
                          ),
                        ),
                        SizedBox(width: 5,),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('YOU GOT',style: TextStyle(color: Color(0Xff8391A1),fontSize: 8,fontWeight: FontWeight.w600),),
                              SizedBox(height: 3,),
                              Text('₹ 196',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w700),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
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
                          Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
                          SizedBox(height: 6,),
                          Text('24 Aug 22 - 11:30 PM',style: TextStyle(color: Color(0Xff3D3D3D),fontSize: 10,fontFamily: 'Urbanist'),),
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

          ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: 5,
            itemBuilder: (context,index)=>GetTrantion(),
          ),
          // Container(
          //   color: Color(0XffFFFFFF),
          //   child: ListView.builder(
          //     shrinkWrap: true,
          //     primary: true,
          //     padding: EdgeInsets.all(5),
          //     itemCount: 5,
          //     itemBuilder: (context,index)=>GetTrantion(),
          //   ),
          // )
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
                Container(height: 48,width:48,color: Colors.white,child: Center(child: Image.asset('assets/pdf.png',scale: 3,))),
                Expanded(
                  child: Container(height:48,color:Color(0XffA8480B),child: Center(child: Text('Download',style: TextStyle(color: Color(0XffFFFFFF),fontFamily: 'Urbanist',fontWeight: FontWeight.w600,fontSize: 15),))),
                ),
              ],
            ),
          ),
        ),
      ),
    );

  }
}
GetTrantion(){
  return Column(
    children: [
      Container(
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
                      Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
                      SizedBox(height: 6,),
                      Text('24 Aug 22 - 11:30 PM',style: TextStyle(color: Color(0Xff3D3D3D),fontSize: 10,fontFamily: 'Urbanist'),),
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
                      Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w500,fontSize: 17,fontFamily: 'Urbanist'),),
                      SizedBox(height: 6,),
                      Text('24 Aug 22 - 11:30 PM',style: TextStyle(color: Color(0Xff3D3D3D),fontSize: 10,fontFamily: 'Urbanist'),),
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
