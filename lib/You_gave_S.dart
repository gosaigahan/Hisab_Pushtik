import 'package:flutter/material.dart';

import 'Suppliers_Detail_history.dart';
class You_gave_S extends StatelessWidget {
  const You_gave_S({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: You_gave_S_2(),
    );
  }
}
class You_gave_S_2 extends StatefulWidget {
  const You_gave_S_2({Key? key}) : super(key: key);

  @override
  State<You_gave_S_2> createState() => _You_gave_S_2State();
}

class _You_gave_S_2State extends State<You_gave_S_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Purchase of ₹ 2039 to Jitendra gohil',
            style: TextStyle(color: Color(0xFFEA4335), fontSize: 18),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
              color: Color(0XffEA4335),
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Suppliers_Detail_history()));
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
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: Icon(
                            Icons.currency_rupee_outlined,
                            color: Color(0xffEA4335),
                          ),
                          hintText: "Enter amount",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
                SizedBox(
                  height: 20,
                ),
                // Container(
                //   padding: EdgeInsets.all(2),
                //   decoration: BoxDecoration(
                //       color: Color(0xFFEEEEEE),
                //       borderRadius: BorderRadius.circular(8)
                //   ),
                //   child: TextFormField(
                //       decoration: InputDecoration(
                //           border: InputBorder.none,
                //           hintText: "Select your Product",
                //           hintStyle:
                //           TextStyle(color: Color(0xff8391A1), fontSize: 14),
                //           fillColor: Color(0xFFEEEEEE),
                //
                //           filled: true)),
                // ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter details(Items, bill no., quantity, etc)",
                          hintStyle:
                          TextStyle(color: Color(0xff8391A1), fontSize: 14),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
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
                      decoration: new BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xffFFFFFF),
                          boxShadow: [new BoxShadow(
                            color: Color(0xffCCDFF2),
                            blurRadius: 4.0,
                          ),]
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                           
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {},
                        child: Row(
                          children: [
                            Image.asset('assets/Group.png'),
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
                              color: Color(0xffEA4335),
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
                      decoration: new BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xffFFFFFF),
                          boxShadow: [new BoxShadow(
                            color: Color(0xffCCDFF2),
                            blurRadius: 4.0,
                          ),]
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                           
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {
                          //Navigator.of(context).push(MaterialPageRoute(builder: (context) => yougave1()));
                        },
                        child: Row(
                          children: [
                            Image.asset('assets/eva_link-2-outline.png'),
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
                height: 50,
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
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}