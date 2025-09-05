import 'package:flutter/material.dart';

import 'More(effective).dart';

class cashbook extends StatelessWidget {
  const cashbook({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: cashbook2(),
    );
  }
}
class cashbook2 extends StatefulWidget {
  const cashbook2({Key? key}) : super(key: key);

  @override
  State<cashbook2> createState() => _cashbook2();
}

class _cashbook2 extends State<cashbook2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0XffA8480B),
        leading: IconButton(onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>More_effective()));
        }, icon: const Icon(Icons.arrow_back_ios_new)),
        title: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(right: 8.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Color(0XffF3F3F3),
                child: Icon(Icons.menu_book_outlined,color: Color(0XffA8480B),),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Center(child: Text('Cashbook',style: TextStyle(fontFamily: 'Urbanist',fontSize: 21,fontWeight: FontWeight.w500),)),
                // Text('Last update at 5 minutes ago',style: TextStyle(fontFamily: 'Urbanist',fontSize: 12),),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.help_outline_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: const Color(0XffA8480B),
              child: Column(
                children: [
                  const SizedBox(height: 15,),
                  Container(
                    height: 109,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0XffCCDFF2),
                        )
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8,bottom: 5),
                          child: IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: const [
                                    Text('₹ 0',style: TextStyle(color: Colors.black,fontFamily: 'Urbanist',fontSize: 20,fontWeight: FontWeight.w500),),
                                    Text('Cash in Hand ',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 10,fontWeight: FontWeight.w500),),
                                  ],
                                ),
                                const VerticalDivider(color: Color(0XffD9D9D9),),
                                Column(
                                  children: const [
                                    Text('₹ 0',style: TextStyle(color: Colors.black,fontFamily: 'Urbanist',fontSize: 20,fontWeight: FontWeight.w500),),
                                    Text("Today's Balance",style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 10,fontWeight: FontWeight.w500),),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 2,),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text('VIEW SALE & EXPENSE REPORT',style: TextStyle(color: Color(0XffA8480B),fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
                            Icon(Icons.keyboard_arrow_right)
                            // Text('₹12',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w700,fontFamily: 'Urbanist'),),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 15,),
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
                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                       Text('13 SEP',style: TextStyle(fontWeight: FontWeight.w500),),
                        SizedBox(height: 3.5,),
                        const Text('0 Entry',style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff8391A1)),)
                      ],
                    ),
                    SizedBox(width: 170,),
                    Column(
                      children: [
                       Text('OUT',style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff8391A1)),),
                        const SizedBox(height: 4,),
                        Row(
                          children: [
                            Icon(Icons.currency_rupee,size: 19,color: Color(0xffEA4335),),Text('0',style: TextStyle(fontSize: 19,color: Color(0xffEA4335)),)
                          ],
                        ),
                      ],
                    ),
                    SizedBox(width: 30,),
                    Column(
                      children: [
                        Text('IN',style: TextStyle(fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff8391A1)),),
                        const SizedBox(height: 4,),
                        Row(
                          children: [
                            Icon(Icons.currency_rupee,size: 19,color: Color(0xff34A853),),Text('0',style: TextStyle(fontSize: 19,color: Color(0xff34A853)),)
                          ],
                        ),
                      ],
                    ),
                  //  const SizedBox(width: 65,),
                    //const SizedBox(width: 65,),

                  ],
                ),
              ),
            ),
            const SizedBox(height: 70,)
          ],
        ),
      ),
      bottomSheet: Container(
        color: const Color(0XffFFFFFF),
        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 16),
        width: double.infinity,
        child: Row   (
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
              //  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>yougave2()));
              },
              child: Container(
                height: 48,
                width: 140,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color:const Color(0XffEA4335),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 3,
                        color: Colors.black12,
                      )
                    ]
                ),
                child: Row(
                  children: [
                    Container(height: 48,color: Colors.white,child: const Center(child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0,horizontal: 10),
                      child: Text(' - ',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),),
                    ))),
                    Container(height:48,child: Center(child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
                      child: Row(
                        children: const [
                          Text('   OUT',style: TextStyle(color: Color(0XffFFFFFF)),),
                        ],
                      ),
                    ))),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10,),
            GestureDetector(
              onTap: (){
             //   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>yougot1()));
              },
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color:const Color(0Xff34A853),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 3,
                        color: Colors.black12,
                      )
                    ]
                ),
                child: Row(
                  children: [

                    Container(
                        height:48,
                        width: 100,
                        child: Center(child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
                      child: Row(
                        children: const [
                          Text('     IN',style: TextStyle(color: Color(0XffFFFFFF)),),
                        ],
                      ),
                    ))),
                    Container(height: 48,color: Colors.white,child: const Center(child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0,horizontal: 10),
                      child:  Text(' + ',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w400),),
                    ))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
