import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Customer_Detail_history.dart';
import 'Edit_Profile_Bank_account.dart';
class Customer_Profile extends StatelessWidget {
  const Customer_Profile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Customer_Profile_2(),
    );
  }
}
class Customer_Profile_2 extends StatefulWidget {
  const Customer_Profile_2({Key? key}) : super(key: key);

  @override
  State<Customer_Profile_2> createState() => _Customer_Profile_2State();
}

class _Customer_Profile_2State extends State<Customer_Profile_2> {
  bool state = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffA8480B),
        title: Text('Add Bank Account'),
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_outlined,),onPressed: (){
           Navigator.of(context).push(MaterialPageRoute(builder: (context) => Customer_Detail_history()));
        },),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  ListTile(
                      title: Text(
                        'Name',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'Jitendra gohil',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/Vector_p.png',scale: 3,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _Name(context);
                        },
                      )),
                  ListTile(
                    title: Text(
                      'Registered number',
                      style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                    ),
                    subtitle: Text(
                      '7878658549',
                      style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                    ),
                    leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/Vector.png',scale: 2,)
                      //Icon(Icons.call_outlined)
                    ),
                  ),
                  ListTile(
                      title: Text(
                        'Business address',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'Hello P4PP+2HX, Sardar Patel ins.....',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/location.png',scale: 2.5,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _BusinessAddress(context);
                        },
                      )),
                  ListTile(
                      title: Text(
                        'GSTIN',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        '8Soft45wm4578pany',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/Group (2).png'),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _GSTIN(context);
                        },
                      )
                  ),
                  ListTile(
                      title: Text(
                        'Bank account',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'SBI2500GKEPZEM',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),

                         child: Image.asset('assets/Vector (8).png',color: Colors.white,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BANKACCOUNT1()));
                        },
                      )),
                  ListTile(
                      title: Text(
                        'Date',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      leading: CircleAvatar(
                          radius: 20,
                          backgroundColor: Color(0xffA8480B),
                          child: Icon(Icons.date_range,color: Colors.white,)
                        //Icon(Icons.call_outlined)
                      ),
                      trailing:  IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _GSTIN(context);
                        },
                      )
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 16),
              child: Text('Customer Settings',style: TextStyle(color: Colors.black26),),
            ),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Send Free SMS',
                      style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                    ),
                    subtitle: Text(
                      '7878658549',
                      style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                    ),
                    leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Icon(Icons.message_outlined,color: Colors.white,)
                      //Icon(Icons.call_outlined)
                    ),
                    trailing:  CupertinoSwitch(
                      value:state,
                      activeColor: Color(0xffA8480B),
                      onChanged: (value){
                        state = value;
                        setState(() {
                          // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>general_new()));
                        });
                      },
                    ),
                  ),
                  ListTile(
                      title: Text(
                        'SMS Language',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'English',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Icon(Icons.language,color: Colors.white,),
                        // child: Image.asset('assets/lan.png',color: Colors.white),
                        //Icon(Icons.call_outlined)
                      ),
                      trailing:  IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          // _Name(context);
                        },
                      )
                  ),
                  ListTile(
                      title: Text(
                        'Trasaction History Link',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/eva_link-2-outline.png',color: Colors.white),
                        //Icon(Icons.call_outlined)
                      ),
                      trailing:  IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          // _Name(context);
                        },
                      )
                  ),
                ],
              ),
            ),
            SizedBox(height: 155,)
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 10),
          height: 48,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0XffA8480B))
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(

              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              // Navigator.of(context).push(MaterialPageRoute(builder: (context) => Product()));
            },
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.delete_outline,color: Color(0XffA8480B),),
                  SizedBox(width: 5,),
                  Text(
                    'DELETE CUSTOMER',
                    style: TextStyle(
                        fontSize: 15,
                        color: const Color(0xffA8480B),
                        fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
void _Name(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Name',
                    style: TextStyle(fontSize: 24, color: Color(0XffA8480B)),
                  ),
                ),
                Divider(),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter your Name",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true)),
                  ),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffA8480B), // instead of primary
                      foregroundColor: Colors.white, // for text/icon color
                    ),
                    onPressed: () {},
                    child: Center(
                      child: Text(
                        'Save',
                        style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xffffffff),
                            fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}
void _BusinessAddress(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Business Address',
                    style: TextStyle(fontSize: 17, color: Color(0XffA8480B)),
                  ),
                ),
                Divider(),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Flat / Building Number",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true)),
                  ),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Area / Locality, City",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true)),
                  ),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Pincode",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true)),
                  ),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffA8480B), // instead of primary
                      foregroundColor: Colors.white, // for text/icon color
                    ),
                    onPressed: () {},
                    child: Center(
                      child: Text(
                        'Save',
                        style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xffffffff),
                            fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}
void _GSTIN(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5)
          ),
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'GSTIN',
                    style: TextStyle(fontSize: 17, color: Color(0XffA8480B)),
                  ),
                ),
                Divider(),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter  GSTIN",
                            hintStyle: TextStyle(color: Color(0xff8391A1)),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true)),
                  ),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffA8480B), // instead of primary
                      foregroundColor: Colors.white, // for text/icon color
                    ),
                    onPressed: () {},
                    child: Center(
                      child: Text(
                        'Save',
                        style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xffffffff),
                            fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}