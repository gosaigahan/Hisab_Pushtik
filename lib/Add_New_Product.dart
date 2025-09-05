import 'package:flutter/material.dart';

import 'Product.dart';
class Add_New_Product extends StatelessWidget {
  const Add_New_Product({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Add_New_Product_2(),
    );
  }
}
class Add_New_Product_2 extends StatefulWidget {
  const Add_New_Product_2({Key? key}) : super(key: key);

  @override
  State<Add_New_Product_2> createState() => _Add_New_Product_2State();
}

class _Add_New_Product_2State extends State<Add_New_Product_2> with TickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    TabController _tabController= TabController(length: 3, vsync: this);
    return Builder(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0XffA8480B),
            elevation: 0,
            leading: IconButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
            }, icon: Icon(Icons.arrow_back_ios_new)),
            title: Text('Add New Product',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          ),
          body: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 15,),

                    Container(
                      padding:  EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Product name",
                              hintStyle: TextStyle(color: Color(0xff8391A1)),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true
                            // labelText: "user email",
                          )),
                    ),
                    SizedBox(height: 15,),
                    Container(
                      padding:  EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color: Color(0xFFEEEEEE),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Product code / Barcode",
                              hintStyle: TextStyle(color: Color(0xff8391A1)),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true
                            // labelText: "user email",
                          )),
                    ),
                    SizedBox(height: 15,),
                    Container(
                      padding:  EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color: Color(0xFFEEEEEE),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                        keyboardType: TextInputType.multiline,
                          maxLines: 5,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Discription",
                              hintStyle: TextStyle(color: Color(0xff8391A1)),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true
                            // labelText: "user email",
                          )),
                    ),
                    SizedBox(height: 15,),
                    Container(
                      padding:  EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color: Color(0xFFEEEEEE),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "HSN/SAC Code",
                              hintStyle: TextStyle(color: Color(0xff8391A1)),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true
                            // labelText: "user email",
                          )),
                    ),

                  ],
                ),
              ),
              Container(
                color: Color(0XffFFFFFF),
                child: TabBar(
                  labelColor: Color(0xffA8480B),//<-- selected text color
                  indicatorColor: Color(0xffA8480B),
                  indicatorSize: TabBarIndicatorSize.label,
                  unselectedLabelColor: Color(0xffD9D9D9),
                  controller: _tabController,
                  labelStyle: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),
                  tabs: [
                    Tab(child: Text('Pricing'),),
                    Tab(child: Text('Stock'),),
                    Tab(child: Text('Online Store'),),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  color: Colors.black12,
                  child: TabBarView(
                      controller: _tabController,
                      children:[
                        Pricing(),
                        Stock(),
                        Online_Store(),
                      ]
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16,vertical: 5),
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
                    Add_Product(context);
                  },
                  child: Center(
                    child: Text(
                      'Next',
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
          ),
        );
      }
    );
  }
}
Pricing(){
  return Builder(
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
            color: Color(0XffFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sale Price',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Sale Price",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Disc. On Sale Price",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Text('Purchase Price',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Purchase Price",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Text('Taxes',style: TextStyle(fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Tax Rate",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
              ],
            ),
          ),
        );
      }
  );
}
Stock(){
  return Builder(
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 5),
            color: Color(0XffFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Opening Stock ",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "As of Date",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "At Price/Unit",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Min Stock Qty",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Item Location",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 20,),
              ],
            ),
          ),
        );
      }
  );
}
Online_Store(){
  return Builder(
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 5),
            color: Color(0XffFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Store Product Price",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 10,),
                Container(
                  padding:  EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Descriptiion",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true
                        // labelText: "user email",
                      )),
                ),
                SizedBox(height: 20,),
              ],
            ),
          ),
        );
      }
  );
}
void Add_Product(BuildContext context) {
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
              Text('Success',style: TextStyle(color: Color(0Xff2B3448),fontSize: 20,fontWeight: FontWeight.w500),),
              SizedBox(height: 10,),
              Text('Waah, successfully product added in you inventory  ',textAlign: TextAlign.center,style: TextStyle(color: Color(0Xff8391A1),fontSize: 15),),
              SizedBox(height: 20,),
              Container(
                width: 200,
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
void cannot_Add_Product(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
          height: 180,
          child: Column(
            children: [
              Baseline(
                baseline: 30,
                baselineType: TextBaseline.ideographic,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0XffFF1400),
                  child: Image.asset('assets/Vector (10).png'),
                ),
              ),
              SizedBox(height: 10,),
              Text('Cancel',style: TextStyle(color: Color(0Xff2B3448),fontSize: 20,fontWeight: FontWeight.w500),),
              SizedBox(height: 10,),
              Text('oops !, Product not added in your inventory',textAlign: TextAlign.center,style: TextStyle(color: Color(0Xff8391A1),fontSize: 15),),
              SizedBox(height: 20,),
              // Container(
              //   width: 200,
              //   margin: EdgeInsets.symmetric(vertical: 10),
              //   height: 48,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(10),
              //     color: Color(0Xff34A853),
              //   ),
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       primary: Colors.transparent,
              //       onSurface: Colors.transparent,
              //       shadowColor: Colors.transparent,
              //     ),
              //     onPressed: () {
              //       Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
              //     },
              //     child: Center(
              //       child: Text(
              //         'All PRODUCT',
              //         style: TextStyle(
              //             fontSize: 16,
              //             color: const Color(0xffffffff),
              //             fontWeight: FontWeight.w700),
              //         textAlign: TextAlign.center,
              //       ),
              //     ),
              //   ),
              // ),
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
                          // Navigator.of(context).push(MaterialPageRoute(builder: (context) => yougot1()));
                        },
                        child: Center(
                          child: Text(
                            'SAVE',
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
                          // Navigator.of(context).push(MaterialPageRoute(builder: (context) => yougot1()));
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
              //       ],
              //     ),
              //   ),
              // )
            ],
          ),
        );
      });
}