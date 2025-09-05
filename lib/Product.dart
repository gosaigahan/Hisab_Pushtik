import 'package:flutter/material.dart';

import 'Add_New_Product.dart';
class Product extends StatelessWidget {
  const Product({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Product2(),
    );
  }
}
class Product2 extends StatefulWidget {
  const Product2({Key? key}) : super(key: key);

  @override
  State<Product2> createState() => _Product2State();
}

class _Product2State extends State<Product2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XffA8480B),
        elevation: 0,
        // leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new)),
        title: Text('My Product ',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                child:GridView.builder(
                    controller: new ScrollController(keepScrollOffset: false),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 1.5),
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) => My_Card()),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0,right: 15),
            child: Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Add_New_Product()));
                },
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
                      Container(height: 48,width: 50,color: Colors.white,child: Center(child: Icon(Icons.person_add,color: Color(0XffA8480B)))),
                      Container(height:48,width:138,color:Color(0XffA8480B),child: Center(child: Text('ADD NEW PRODUCT',style: TextStyle(color: Color(0XffFFFFFF)),))),
                    ],
                  ),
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
      ),
    );
  }
}
My_Card(){
  return Builder( builder: (context){
    return  GestureDetector(
      onTap: (){
        Option(context);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          // shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 1.0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(10),
              height: 93,
              decoration: BoxDecoration(
                color: Color(0XffD9D9D9),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0,),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Product Name',style: TextStyle(fontSize: 14,fontFamily: 'Urbanist'),),
                  SizedBox(height: 5,),
                  Text('Small Discription is\nhere to write from',style: TextStyle(fontSize: 12,color: Color(0Xff7C7A7A),fontFamily: 'Urbanist'),),
                  SizedBox(height: 7,),
                  Text('₹ 240',style: TextStyle(color: Color(0XffA8480B),fontFamily: 'Urbanist',fontSize: 12),),
                ],
              ),
            )
          ],
         ),
       ),
      );
    }
  );
}
void Option(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          color: Colors.white,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Add_New_Product()));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    width: double.infinity,
                    color: Color(0XffFFFFFF),
                    child: Center(child: Text('Edit')),
                  ),
                ),
                Divider(),
                GestureDetector(
                  onTap: (){
                    Delete(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    width: double.infinity,
                    color: Color(0XffFFFFFF),
                    child: Center(child: Text('Delet')),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}
void Delete(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          color: Colors.white,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/mdi_timeline-question.png'),
                ),
                Text('Are you sure ?',style: TextStyle(color: Color(0XffA8480B)),),
                SizedBox(height: 4,),
                Text('after deleting product it will remove from your inventory',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12),),
                SizedBox(height: 10,),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0XffEA4335),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(

                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            Delete_f(context);
                          },
                          child: Center(
                            child: Text(
                              'DELETE',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: const Color(0xffffffff),
                                  fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0XffA8480B))
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(

                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
                          },
                          child: Center(
                            child: Text(
                              'CANCLE',
                              style: TextStyle(
                                  fontSize: 15,
                                  color: const Color(0xffA8480B),
                                  fontWeight: FontWeight.w400),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      });
}
void Delete_f(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
          height: 210,
          child: Column(
            children: [
              Baseline(
                baseline: 15,
                baselineType: TextBaseline.ideographic,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0Xff34A853),
                  child: Icon(Icons.check,color: Color(0XffFFFFFF),size: 50,),
                ),
              ),
              SizedBox(height: 10,),
              Text('Delete Success',style: TextStyle(color: Color(0Xff2B3448),fontSize: 20,fontWeight: FontWeight.w500),),
              SizedBox(height: 10,),
              Text('Waah, successfully Delete product in you inventory ',textAlign: TextAlign.center,style: TextStyle(color: Color(0Xff8391A1),fontSize: 15),),
              SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0Xff34A853),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                           
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
                        },
                        child: Center(
                          child: Text(
                            'All PRODUCT',
                            style: TextStyle(
                                fontSize: 16,
                                color: const Color(0xffffffff),
                                fontWeight: FontWeight.w700),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      height: 48,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0XffA8480B))
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                           
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
                        },
                        child: Center(
                          child: Text(
                            'CANCLE',
                            style: TextStyle(
                                fontSize: 15,
                                color: const Color(0xffA8480B),
                                fontWeight: FontWeight.w400),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Container(
              //   color: Colors.white,
              //   margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              //   width: double.infinity,
              //   child: SingleChildScrollView(
              //     child: Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.all(8.0),
              //           child: Image.asset('assets/mdi_timeline-question.png'),
              //         ),
              //         Text('Are you sure ?',style: TextStyle(color: Color(0XffA8480B)),),
              //         SizedBox(height: 4,),
              //         Text('after deleting product it will remove from your inventory',style: TextStyle(color: Color(0Xff8391A1),fontFamily: 'Urbanist',fontSize: 12),),
              //         SizedBox(height: 10,),
              //         Row(
              //           children: [
              //             Expanded(
              //               child: Container(
              //                 margin: EdgeInsets.symmetric(vertical: 10),
              //                 height: 48,
              //                 decoration: BoxDecoration(
              //                   borderRadius: BorderRadius.circular(10),
              //                   color: Color(0XffEA4335),
              //                 ),
              //                 child: ElevatedButton(
              //                   style: ElevatedButton.styleFrom(
              //                     primary: Colors.transparent,
              //                     onSurface: Colors.transparent,
              //                     shadowColor: Colors.transparent,
              //                   ),
              //                   onPressed: () {
              //                     // Navigator.of(context).push(MaterialPageRoute(builder: (context) => yougot1()));
              //                   },
              //                   child: Center(
              //                     child: Text(
              //                       'SAVE',
              //                       style: TextStyle(
              //                           fontSize: 16,
              //                           color: const Color(0xffffffff),
              //                           fontWeight: FontWeight.w700),
              //                       textAlign: TextAlign.center,
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             SizedBox(width: 10,),
              //             Expanded(
              //               child: Container(
              //                 margin: EdgeInsets.symmetric(vertical: 10),
              //                 height: 48,
              //                 decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.circular(10),
              //                     border: Border.all(color: Color(0XffA8480B))
              //                 ),
              //                 child: ElevatedButton(
              //                   style: ElevatedButton.styleFrom(
              //                     primary: Colors.transparent,
              //                     onSurface: Colors.transparent,
              //                     shadowColor: Colors.transparent,
              //                   ),
              //                   onPressed: () {
              //                     // Navigator.of(context).push(MaterialPageRoute(builder: (context) => yougot1()));
              //                   },
              //                   child: Center(
              //                     child: Text(
              //                       'CANCLE',
              //                       style: TextStyle(
              //                           fontSize: 15,
              //                           color: const Color(0xffA8480B),
              //                           fontWeight: FontWeight.w400),
              //                       textAlign: TextAlign.center,
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ],
              //         )
              //       ],
              //     ),
              //   ),
              // )
            ],
          ),
        );
      });
}
