import 'package:flutter/material.dart';
import 'Add_bank_account_detail.dart';
import 'Add_bank_account_detail_upi.dart';
import 'HomeScreen_money.dart';
class Send_Money extends StatelessWidget {
  const Send_Money({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Send_Money_2(),
    );
  }
}
class Send_Money_2 extends StatefulWidget {
  const Send_Money_2({Key? key}) : super(key: key);

  @override
  State<Send_Money_2> createState() => _Send_Money_2State();
}

class _Send_Money_2State extends State<Send_Money_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text('Send Money',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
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
          SizedBox(height: 15,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 7,horizontal: 7),
                        decoration: BoxDecoration(
                            color: Color(0XffA8480B),
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 10,
                                color: Colors.black12,
                              ),
                            ]
                        ),
                        child: Image.asset('assets/Vector (5).png',scale: 4,),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('Bank Account',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff3D3D3D)),),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 15,),
                Container(
                  decoration: BoxDecoration(
                      color: Color(0XffA8480B),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 35),
                        child: Text('UPI ID',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0XffFFFFFF),),),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0XffFFFFFF),
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 10,
                                color: Colors.black12,
                              ),
                            ]
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3.0),
                          child: Image.asset('assets/upi-icon 1.png',scale: 5,),
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            ),
          ),
          SizedBox(height: 15,),
          Container(
            height: 40,
            margin: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.white,
                border: Border.all(
                  color: Color(0XffBBBBBB),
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

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(5),
              itemCount: 5,
              itemBuilder: (context,index)=>Sendmoney(),
            ),
          ),
        ],
      ),
    );
  }
}
Sendmoney(){
  return Builder(
      builder: (context) {
        return GestureDetector(
          onTap: (){
            _Sendmoney(context);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          child: Text('JG',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500),),
                          backgroundColor: Color(0XffF3F3F3),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
                            Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                          ],
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('₹ 12',style: TextStyle(color: Color(0XffEA4335),fontSize: 16,fontFamily: 'Urbanist',fontWeight: FontWeight.w500),),
                        Text('Request',style: TextStyle(color: Color(0Xff002066),fontSize: 13,fontFamily: 'Urbanist'),),
                      ],
                    )
                  ],
                ),
              ),
              Divider()
            ],
          ),
        );
      }
  );
}
void _Sendmoney(BuildContext context){
  showModalBottomSheet(isScrollControlled:true,context: context, builder: (context){
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('Send Money ',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Color(0xffA8480B),fontFamily: 'Urbanist'),),
        ),
        Divider(color: Color(0XffD9D9D9),),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    child: Text('JG',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500),),
                    backgroundColor: Color(0XffF3F3F3),
                  ),
                  SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
                      Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                    ],
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('₹ 12',style: TextStyle(color: Color(0Xff34A853),fontSize: 16,fontFamily: 'Urbanist',fontWeight: FontWeight.w500),),
                  Text('You’ll Give',style: TextStyle(color: Color(0Xff002066),fontSize: 13,fontFamily: 'Urbanist'),),
                ],
              )
            ],
          ),
        ),
        Center(
          child: Column(
            children: [
              SizedBox(
                width: 150,
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                    decoration:InputDecoration(
                        border: InputBorder.none,
                        fillColor: Color(0xFFEEEEEE),
                        filled: true
                      // labelText: "user password",
                    ),
                  ),
                ),
              ),
              Text('You are paying Gahan',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12),),

            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Divider(color: Color(0XffD9D9D9),),
        ),
        GestureDetector(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Add_bank_account_detail()));
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 15,left: 16,right: 16),
            decoration: BoxDecoration(
                color: Color(0XffFFFFFF),
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  ),
                ]
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 7,horizontal: 7),
                  decoration: BoxDecoration(
                      color: Color(0XffA8480B),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Image.asset('assets/Vector (5).png',scale: 4,),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Bank Account',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff3D3D3D)),),
                      SizedBox(width: 150,), Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Add_bank_account_detail_upi()));
          },
          child: Container(
            margin: EdgeInsets.only(left: 16,right: 16),
            decoration: BoxDecoration(
                color: Color(0XffA8480B),
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  ),
                ]
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: Image.asset('assets/upi-icon 1.png',scale:5,),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text('UPI ID',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0XffFFFFFF),),),
                      SizedBox(width: 200,), Icon(Icons.navigate_next,color: Color(0XffFFFFFF),),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
        SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Don’t have bank details ?',style: TextStyle(color: Color(0Xff2B3448),fontSize: 17,fontWeight: FontWeight.w600),),
                  Text('Ask Gahan via',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
                ],
              ),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/Group 9436.png'),

                      SizedBox(height: 5,),
                      Text('Whatsapp',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
                    ],
                  ),
                  SizedBox(width: 15,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/Vector (6).png'),
                      SizedBox(height: 5,),
                      Text('SMS',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          height: 48,
          decoration: BoxDecoration(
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
                'Save',
                style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 15,
                    color: const Color(0xffffffff),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  });
}


// void _Sendmoney(BuildContext context){
//   showModalBottomSheet(context: context, builder: (context){
//     return SingleChildScrollView(
//       child: Container(
//         color: Color(0XffFFFFFF),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text('Send Money ',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Color(0xffA8480B),fontFamily: 'Urbanist'),),
//             ),
//             Divider(color: Color(0XffD9D9D9),),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 15),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 25,
//                         child: Text('JG',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500),),
//                         backgroundColor: Color(0XffF3F3F3),
//                       ),
//                       SizedBox(width: 10,),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
//                           Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
//                         ],
//                       )
//                     ],
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text('₹ 12',style: TextStyle(color: Color(0XffEA4335),fontSize: 16,fontFamily: 'Urbanist',fontWeight: FontWeight.w500),),
//                       Text('Request',style: TextStyle(color: Color(0Xff002066),fontSize: 13,fontFamily: 'Urbanist'),),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             Center(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     width: 150,
//                     child: TextFormField(
//                       decoration: InputDecoration(
//                           border: InputBorder.none,
//                           fillColor: Color(0xFFEEEEEE),
//                           filled: true
//                         // labelText: "user password",
//                       ),
//                     ),
//                   ),
//                   Text('You are paying Gahan',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12),),
//
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 10.0),
//               child: Divider(color: Color(0XffD9D9D9),),
//             ),
//             GestureDetector(
//               onTap: (){
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Add_bank_account_detail()));
//               },
//               child: Container(
//                 margin: EdgeInsets.only(bottom: 15,left: 16,right: 16),
//                 decoration: BoxDecoration(
//                     color: Color(0XffFFFFFF),
//                     boxShadow: [
//                       BoxShadow(
//                         blurRadius: 10,
//                         color: Colors.black12,
//                       ),
//                     ]
//                 ),
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(vertical: 7,horizontal: 7),
//                       decoration: BoxDecoration(
//                           color: Color(0XffA8480B),
//                           boxShadow: [
//                             BoxShadow(
//                               blurRadius: 10,
//                               color: Colors.black12,
//                             ),
//                           ]
//                       ),
//                       child: Image.asset('assets/Vector (5).png'),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 10),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text('Bank Account',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0Xff3D3D3D)),),
//                           Icon(Icons.navigate_next,color: Color(0XffA8480B),),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             GestureDetector(
//               onTap: (){
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Add_bank_account_detail_upi()));
//               },
//               child: Container(
//                 margin: EdgeInsets.only(left: 16,right: 16),
//                 decoration: BoxDecoration(
//                     color: Color(0XffA8480B),
//                     boxShadow: [
//                       BoxShadow(
//                         blurRadius: 10,
//                         color: Colors.black12,
//                       ),
//                     ]
//                 ),
//                 child: Row(
//                   children: [
//
//                     Container(
//
//                       decoration: BoxDecoration(
//                           color: Color(0XffFFFFFF),
//                           boxShadow: [
//                             BoxShadow(
//                               blurRadius: 10,
//                               color: Colors.black12,
//                             ),
//                           ]
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 3.0),
//                         child: Image.asset('assets/upi-icon 1.png'),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 35),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text('UPI ID',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist',fontSize: 15,color: Color(0XffFFFFFF),),),
//                           Icon(Icons.navigate_next,color: Color(0XffFFFFFF),),
//                         ],
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 10,),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('Don’t have bank details ?',style: TextStyle(color: Color(0Xff2B3448),fontSize: 17,fontWeight: FontWeight.w600),),
//                       Text('Ask Gahan via',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Image.asset('assets/Group 9436.png'),
//                           SizedBox(height: 5,),
//                           Text('Whatsapp',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
//                         ],
//                       ),
//                       SizedBox(width: 15,),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Image.asset('assets/Vector (6).png'),
//                           SizedBox(height: 5,),
//                           Text('SMS',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,),),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               height: 48,
//               decoration: BoxDecoration(
//                 color: Color(0XffA8480B),
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   primary: Colors.transparent,
//                   onSurface: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                 ),
//                 onPressed: () {
//                   // Navigator.of(context).push(MaterialPageRoute(builder: (context) => bottom_navbar()));
//                 },
//                 child: Center(
//                   child: Text(
//                     'Save',
//                     style: TextStyle(
//                         fontFamily: 'Urbanist',
//                         fontSize: 15,
//                         color: const Color(0xffffffff),
//                         fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   });
// }