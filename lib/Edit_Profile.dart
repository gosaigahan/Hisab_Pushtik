
import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:flutter/material.dart';

import 'Edit_Profile_Bank_account.dart';
import 'More(effective).dart';

class editprofile1 extends StatelessWidget {
  const editprofile1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: editprofile(),
    );
  }
}

class editprofile extends StatefulWidget {
  const editprofile({Key? key}) : super(key: key);

  @override
  State<editprofile> createState() => _editprofileState();
}

class _editprofileState extends State<editprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xffA8480B),
          title: Text(
            'My Profile',
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
              color: Color(0XffFFFFFF),
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => More_effective()));
            },
          )),
      body: SingleChildScrollView(
          child:
          Column(
              crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Text(
                'Personal Info',
                style: TextStyle(color: Color(0xff8391A1)),
              ),
            ),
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
                        'Business name',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'Mechodal Technology',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/Vector (7).png',scale: 2,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _BusinessName(context);
                        },
                      )),
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Business Info',
                style: TextStyle(color: Color(0xff8391A1)),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              color: Colors.white,
              child: Column(
                children: [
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
                        'Business Category',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'Software company',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/home_i.png',scale: 3,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _sell(context);
                        },
                      )),
                  ListTile(
                      title: Text(
                        'Business Type',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'Software company',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/busines type icon.png',scale: 2.5,),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _work(context);
                        },
                      )),
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Financial info',
                style: TextStyle(color: Color(0xff8391A1)),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              color: Colors.white,
              child: Column(
                children: [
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
                      )),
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
                        'KYC  Info',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'KYC Pending',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/carbon_data-refinery-reference.png'),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {},
                      )),
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Financial info',
                style: TextStyle(color: Color(0xff8391A1)),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              color: Colors.white,
              child: ListTile(
                  title: Text(
                    'Refer & Earn',
                    style: TextStyle(color: Color(0xff2B3448), fontSize: 18),
                  ),
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xffA8480B),
                    child: Image.asset('assets/carbon_data-refinery-reference.png'),
                  ),
                  trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white, // instead of primary
                        side: BorderSide(color: Color(0xffA8480B)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {

                      },
                      child: Text(
                        "Refer now",
                        style: TextStyle(color: Color(0xffA8480B)),
                      ))),
            ),
          ])),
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
void _BusinessName(BuildContext context) {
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
                    'Business Name',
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
                            hintText: "Enter your Business/Shop Name",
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
void _sell(BuildContext context) {
  showModalBottomSheet(context: context, builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'What do you sell ?',
                  style: TextStyle(fontSize: 17, color: Color(0XffA8480B)),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Kirana',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Medical',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Apparel',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Electronics',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Mobile',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Center(child: Text('Financial Service',style: TextStyle(color: Color(0XffA8480B)),)),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Insurance',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Digital',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Agriculture',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(      //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Education',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Computer',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom( //<-- SEE HERE
                        backgroundColor: Color(0XffFFFFFF),
                        side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                      ),
                      child: Text('Tour & Travel',style: TextStyle(color: Color(0XffA8480B)),),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom( //<-- SEE HERE
                  backgroundColor: Color(0XffFFFFFF),
                  side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Other',style: TextStyle(color: Color(0XffA8480B)),),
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
        );
      });
}
void _work(BuildContext context) {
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
                    'What do you work as ?',
                    style: TextStyle(fontSize: 17, color: Color(0XffA8480B)),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Retailer / Shop',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Manufacture',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Wholesaler',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Service',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Distributoer',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom( //<-- SEE HERE
                          backgroundColor: Color(0XffFFFFFF),
                          side: BorderSide(width: 1.0,color: Color(0XffE1DFDD)),
                        ),
                        child: Text('Other',style: TextStyle(color: Color(0XffA8480B)),),
                      ),
                    ),
                  ],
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
