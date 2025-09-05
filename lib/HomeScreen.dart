import 'package:flutter/material.dart';

import 'Customer_Detail_history.dart';
import 'Report_of_Suppliers.dart';
import 'Report_of_customer.dart';
import 'Suppliers_Detail_history.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen2(),
    );
  }
}
class HomeScreen2 extends StatefulWidget {

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> with TickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    TabController _tabController= TabController(length: 2, vsync: this);
    return Builder(
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Color(0XffA8480B),
            title: Row(
              children: [
                Text('Business name show here',style: TextStyle(color: Color(0XffFFFFFF),fontWeight: FontWeight.w600,fontSize: 17,fontFamily: 'Urbanist'),),
                 IconButton(onPressed: (){}, icon: Image.asset('assets/ep_edit.png')),

              ],
            ),
          ),
          body: Column(
                children: [
                  Container(
                    color: Color(0XffA8480B),
                    child: TabBar(
                      indicatorPadding: EdgeInsets.symmetric(horizontal:15,),
                      labelColor: Color(0xffFFFFFF),//<-- selected text color
                      indicatorColor: Color(0xffFFFFFF),
                      //indicatorSize: TabBarIndicatorSize.label,
                      unselectedLabelColor: Color(0XffFFFFFF),
                      controller: _tabController,
                      labelStyle: TextStyle(color: Color(0XffFFFFFF),fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),
                      tabs: [
                        Tab(child: Text('Customers'),),
                        Tab(child: Text('Suppliers'),),
                      ],
                    ),
                  ),
                     SizedBox(
                       height: 2,
                       child: Container(
                         color: Color(0XffA8480B),
                       ),
                     ),
                  Expanded(
                    child: TabBarView(
                        controller: _tabController,
                        children:[
                          Customers(),
                          Suppliers()
                        ]
                    ),
                  ),
                ],
              ),
              // Padding(
              //   padding: const EdgeInsets.only(bottom: 20.0,right: 15),
              //   child: Align(
              //     alignment: Alignment.bottomRight,
              //     child: Container(
              //       height: 48,
              //       width: 188,
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(4),
              //         boxShadow: [
              //           BoxShadow(
              //             blurRadius: 2,
              //             color: Colors.black12,
              //           )
              //         ]
              //       ),
              //       child: Row(
              //         children: [
              //           Container(padding: EdgeInsets.all(10),color: Colors.white,child: Icon(Icons.person_add,color: Color(0XffA8480B))),
              //           Container(padding: EdgeInsets.symmetric(vertical: 14,horizontal: 18),color:Color(0XffA8480B),child: Text('ADD CUSTOMER',style: TextStyle(color: Color(0XffFFFFFF)),)),
              //         ],
              //       ),
              //     ),
              //     // child:  FloatingActionButton.extended(onPressed: () {
              //     //
              //     // },label: Row(
              //     //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     //   children: [
              //     //     Container(padding: EdgeInsets.all(10),color: Colors.white,child: Icon(Icons.person_add,color: Color(0XffA8480B))),
              //     //     SizedBox(width: 5,),
              //     //     Container(color:Color(0XffA8480B),child: Text('ADD CUSTOMER',style: TextStyle(color: Color(0XffFFFFFF)),)),
              //     //   ],),
              //     //   shape: RoundedRectangleBorder(
              //     //       borderRadius: BorderRadius.all(Radius.circular(4))),
              //     //   backgroundColor: Color(0XffA8480B),
              //     // ),
              //   ),
              // )
        );
      }
    );
  }
}
Customers(){
  return Builder(
    builder: (context) {
      return Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 55,
                color: Color(0XffA8480B),
              ),
              Baseline(
                baseline: 1,
                baselineType: TextBaseline.alphabetic,
                child: Container(

                  margin: EdgeInsets.symmetric(horizontal: 13),
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 28,bottom: 15),
                        child: IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Text('₹ 2000',style: TextStyle(color: Color(0Xff34A853),fontFamily: 'Urbanist',fontSize: 30,fontWeight: FontWeight.w500),),
                                  Text('You will give',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12,fontWeight: FontWeight.w500),),
                                ],
                              ),
                              VerticalDivider(color: Color(0XffD9D9D9),),
                              Column(
                                children: [
                                  Text('₹ 0',style: TextStyle(color: Color(0XffEA4335),fontFamily: 'Urbanist',fontSize: 30,fontWeight: FontWeight.w500),),
                                  Text('You will get',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12,fontWeight: FontWeight.w500),),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Color(0XffD9D9D9),),
                      GestureDetector(
                          onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Report_of_customer()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text('VIEW REPORT >',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500,fontSize: 15),),
                          ))
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 1,
                          color: Colors.black12
                      )
                    ]
                ),
                child: Column(
                  children: [
                    SizedBox(height: 15,),
                    Container(
                      height: 40,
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

                    ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.all(5),
                      itemCount: 3,
                      itemBuilder: (context,index)=>GetTrantion(),
                    ),
                    SizedBox(height: 15,),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0,right: 15),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 48,
                width: 188,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 2,
                        color: Colors.black12,
                      )
                    ]
                ),
                child: Row(
                  children: [
                    Container(height: 48,width: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                          color: Colors.white,
                        ),
                        child: Center(child: Icon(Icons.person_add,color: Color(0XffA8480B)))),
                    Container(height:48,width:138,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color:Color(0XffA8480B),
                        ),
                        child: Center(child: Text('ADD CUSTOMER',style: TextStyle(color: Color(0XffFFFFFF)),))),
                  ],
                ),
              ),
              // child:  FloatingActionButton.extended(onPressed: () {
              //
              // },label: Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Container(padding: EdgeInsets.all(10),color: Colors.white,child: Icon(Icons.person_add,color: Color(0XffA8480B))),
              //     SizedBox(width: 5,),
              //     Container(color:Color(0XffA8480B),child: Text('ADD CUSTOMER',style: TextStyle(color: Color(0XffFFFFFF)),)),
              //   ],),
              //   shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.all(Radius.circular(4))),
              //   backgroundColor: Color(0XffA8480B),
              // ),
            ),
          )
        ],
      );
    }
  );
}
Suppliers(){
  return Builder(
    builder: (context) {
      return Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 55,
                color: Color(0XffA8480B),
              ),
              Baseline(
                baseline: 1,
                baselineType: TextBaseline.alphabetic,
                child: Container(

                  margin: EdgeInsets.symmetric(horizontal: 13),
                  decoration: BoxDecoration(
                      color: Color(0XffFFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black12,
                        ),
                      ]
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 28,bottom: 15),
                        child: IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Text('₹ 2000',style: TextStyle(fontFamily: 'Urbanist',fontSize: 30,fontWeight: FontWeight.w500,color: Color(0xff34A853)),),
                                  Text('Purchase',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12,fontWeight: FontWeight.w500),),
                                ],
                              ),
                              VerticalDivider(color: Color(0XffD9D9D9),),
                              Column(
                                children: [
                                  Text('₹ 0',style: TextStyle(color: Color(0XffEA4335),fontFamily: 'Urbanist',fontSize: 30,fontWeight: FontWeight.w500),),
                                  Text('You will get',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12,fontWeight: FontWeight.w500),),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Color(0XffD9D9D9),),
                      GestureDetector(
                          onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Report_of_Suppliers()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text('VIEW REPORT >',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w700,fontSize: 15),),
                          ))
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 1,
                          color: Colors.black12
                      )
                    ]
                ),
                child: Column(
                  children: [
                    SizedBox(height: 15,),
                    Container(
                      height: 40,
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

                    ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.all(5),
                      itemCount: 5,
                      itemBuilder: (context,index)=>GetTrantion_s(),
                    ),

                    SizedBox(height: 15,),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0,right: 15),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 48,
                width: 188,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 2,
                        color: Colors.black12,
                      )
                    ]
                ),
                child: Row(
                  children: [
                    Container(height: 48,width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Colors.white,
                        ),
                        child: Center(child: Icon(Icons.person_add,color: Color(0XffA8480B)))),
                    Container(height:48,width:138,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                          color:Color(0XffA8480B),
                        ),
                        child: Center(child: Text('ADD SUPPLIERS',style: TextStyle(color: Color(0XffFFFFFF)),))),
                  ],
                ),
              ),
              // child:  FloatingActionButton.extended(onPressed: () {
              //
              // },label: Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Container(padding: EdgeInsets.all(10),color: Colors.white,child: Icon(Icons.person_add,color: Color(0XffA8480B))),
              //     SizedBox(width: 5,),
              //     Container(color:Color(0XffA8480B),child: Text('ADD CUSTOMER',style: TextStyle(color: Color(0XffFFFFFF)),)),
              //   ],),
              //   shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.all(Radius.circular(4))),
              //   backgroundColor: Color(0XffA8480B),
              // ),
            ),
          )
        ],
      );
    }
  );
}
GetTrantion(){
  return Builder(
    builder: (context) {
      return GestureDetector(
        onTap: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Customer_Detail_history()));
        },
        child: Column(
          children: [
            Divider(color: Color(0XffD9D9D9),),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [

                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0XffF3F3F3),
                          child: Text('jg',style: TextStyle(fontWeight: FontWeight.w500,color: Color(0xffA8480B)),),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
                            SizedBox(height: 2,),
                            Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                          ],
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text('₹12',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w400),),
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
        ),
      );
    }
  );
}
GetTrantion_s(){
  return Builder(
    builder: (context) {
      return GestureDetector(
        onTap: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Suppliers_Detail_history()));
        },
        child: Column(
          children: [
            Divider(color: Color(0XffD9D9D9),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [

                    Padding(
                      padding: const EdgeInsets.only(left: 15.0),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Color(0XffF3F3F3),
                        child: Text('jg',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Color(0xffA8480B)),),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
                          SizedBox(height: 2,),
                          Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                        ],
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text('₹12',style: TextStyle(color: Color(0Xff34A853),fontSize: 20,fontWeight: FontWeight.w400),),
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
          ],
        ),
      );
    }
  );
}
