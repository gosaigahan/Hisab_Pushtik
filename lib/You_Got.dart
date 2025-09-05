import 'package:flutter/material.dart';

import 'Customer_Detail_history.dart';

class yougot1 extends StatelessWidget {
  const yougot1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: yougot(),
    );
  }
}

class yougot extends StatefulWidget {
  const yougot({Key? key}) : super(key: key);

  @override
  State<yougot> createState() => _yougotState();
}

class _yougotState extends State<yougot> {
  final List<String> items = [
    'Item1',
    'Item2',
    'Item3',
    'Item4',
    'Item5',
    'Item6',
    'Item7',
    'Item8',
  ];
  String? selectedValue;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
              centerTitle: true,
              backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                'You Got ₹ 2039 to Jitendra gohil',
                style: TextStyle(color: Color(0xFF34A853), fontSize: 18),
              ),
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_outlined,
                  color: Color(0Xff34A853),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Customer_Detail_history()));
                },
              )),
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: 28,
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color:  Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.currency_rupee_outlined,
                                color: Color(0xff34A853),
                              ),
                              hintText: "Enter amount",
                              hintStyle: TextStyle(color: Color(0xff8391A1)),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true
                            // labelText: "user email",
                          )),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color:  Color(0xFFEEEEEE),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child:Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            color: Color(0xFFEEEEEE),
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child:DropdownButtonFormField<String>(
                          value: selectedValue,
                          isExpanded: true,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xffF7F7F7),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          ),
                          icon: const Icon(Icons.arrow_drop_down, size: 20),
                          hint: const Text('Select your Product'),
                          items: items.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedValue = value!;
                            });
                          },
                        )

                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color:  Color(0xFFEEEEEE),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Discount",
                              hintStyle:
                              TextStyle(color: Color(0xff8391A1), fontSize: 14),
                              fillColor: Color(0xFFEEEEEE),
                              filled: true)),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Color(0XffFFFFFF),
                              boxShadow: [
                                BoxShadow(
                                    blurRadius: 5,
                                    color: Colors.black26
                                )
                              ]
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(

                              shadowColor: Colors.transparent,
                            ),
                            onPressed: () {},
                            child: Row(
                              children: [
                                Image.asset('assets/Group.png',color: Color(0Xff34A853),),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  '24 Aug 22',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: const Color(0xff2B3448),
                                      fontWeight: FontWeight.w700),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Icon(
                                  Icons.arrow_drop_down,
                                  color: Color(0xff34A853),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Color(0XffFFFFFF),
                              boxShadow: [
                                BoxShadow(
                                    blurRadius: 5,
                                    color: Colors.black26
                                )
                              ]
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(

                              shadowColor: Colors.transparent,
                            ),
                            onPressed: () {},
                            child: Row(
                              children: [
                                Image.asset('assets/eva_link-2-outline.png',color: Color(0Xff34A853),),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  'Attach bills',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: const Color(0xff2B3448),
                                      fontWeight: FontWeight.w700),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Color(0Xff34A853),
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(

                        shadowColor: Colors.transparent,
                      ),
                      onPressed: () {},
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
              ],
            ),
          ),
        ));
  }
}