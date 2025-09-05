import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'More(effective).dart';
class Business_Card extends StatelessWidget {
  const Business_Card({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Business_Card_2(),
    );
  }
}
class Business_Card_2 extends StatefulWidget {
  const Business_Card_2({Key? key}) : super(key: key);

  @override
  State<Business_Card_2> createState() => _Business_Card_2State();
}

class _Business_Card_2State extends State<Business_Card_2> {
  final controller =PageController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xffA8480B),
          title: Text(
            'Business Card',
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
        child: Column(
          children: [
            Container(
              height: 200,
              margin: EdgeInsets.only(bottom: 30),
              child: PageView(
                controller: controller,
                children: [
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Image.asset('assets/Front.png'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SmoothPageIndicator(
                    controller:controller,
                    count:6,
                    effect: WormEffect(
                      spacing: 10,
                      dotColor: Color(0XffE8C3A7),
                      activeDotColor: Color(0XffA8480B),
                    ),
                    onDotClicked: (index) =>controller.animateToPage(index, duration: Duration(microseconds: 500), curve: Curves.easeIn),
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 20),
              color: Color(0XffFFFFFF),
              child: Column(
                children: [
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
                        child: Image.asset('assets/Vector (7).png'),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _BusinessName(context);
                        },
                      )
                  ),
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
                        child: Image.asset('assets/busines type icon.png'),
                      ),
                      ),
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
                        child: Image.asset('assets/home_i.png'),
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
                          child: Icon(Icons.location_on_outlined)
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          _BusinessAddress(context);
                        },
                      )
                  ),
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
                        child: Icon(Icons.call_outlined)
                      //Icon(Icons.call_outlined)
                    ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          // _work(context);
                        },
                      )
                  ),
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
                        child: Image.asset('assets/Vector_p.png'),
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
                        'Business Email',
                        style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                      ),
                      subtitle: Text(
                        'MilanGohil@gmail.com',
                        style: TextStyle(color: Color(0xff2B3448), fontSize: 17),
                      ),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffA8480B),
                        child: Image.asset('assets/Vector (15).png'),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: Color(0XffA8480B),
                        ),
                        onPressed: () {
                          // _Name(context);
                        },
                      )),
                ],
              ),
            )
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(

                    border: Border.all(color: const Color(0xffA8480B))),
                height: 48,
                child: Row(
                  children: [
                    Container(
                      color: const Color(0xffA8480B),
                      child: Icon(
                        Icons.download,color: Color(0XffFFFFFF),
                      ),
                      width: 45,
                      height: 48,
                    ),
                    Center(
                      child: Container(
                        height: 48,
                        child:  Center(
                          child: Text(
                            '   DOWNLOAD',
                            style: const TextStyle(
                                color: Color(0xffA8480B),
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Container(
                color: const Color(0xffA8480B),
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Center(
                      child: Container(
                        height: 48,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              '      SHARE',
                              style: TextStyle(
                                  color: const Color(0xffFFFFFF),
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 48,
                      color: Colors.white,
                      width: 45,
                      child: Image.asset("assets/whatsapp.png"),
                    )
                  ],
                ),
              ),
            )
          ],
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
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter your Name",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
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
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter your Business/Shop Name",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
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
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Flat / Building Number",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Area / Locality, City",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
                Container(
                  height: 48,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Pincode",
                          hintStyle: TextStyle(color: Color(0xff8391A1)),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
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
                CustomRadioButton(
                  selectedBorderColor: Color(0xffE1DFDD),
                  unSelectedBorderColor: Color(0xffE1DFDD),
                  elevation: 0,
                  absoluteZeroSpacing: true,
                  unSelectedColor: Color(0xffFFFFFF),
                  buttonLables: [
                    'Retailer / Shop',
                    'Manufacture',
                    'Wholesaler',
                    'Service',
                    'Distributoer'
                        'Other'
                  ],
                  buttonValues: [
                    "Retailer / Shop",
                    "Manufacture",
                    "Wholesaler",
                    "Service",
                    "Distributoer",
                    "Other",
                  ],
                  buttonTextStyle: ButtonTextStyle(
                      selectedColor: Color(0xffA8480B),
                      unSelectedColor: Color(0xffE1DFDD),
                      textStyle: TextStyle(fontSize: 16)),
                  radioButtonValue: (value) {
                    print(value);
                  },
                  selectedColor: Colors.transparent,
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
              CustomRadioButton(
                selectedBorderColor: Color(0xffE1DFDD),
                unSelectedBorderColor: Color(0xffE1DFDD),

                elevation: 0,
                absoluteZeroSpacing: true,
                unSelectedColor: Color(0xffFFFFFF),
                buttonLables: [
                  'Kirana',
                  'Medical',
                  'Apparel',
                  'Electronics',
                  'Mobile',
                  'Financial Service',
                  'Insurance',
                  'Digital',
                  'Agriculture',
                  'Education',
                  'Computer',
                  'Tour & Travel',
                  'Other'
                ],
                buttonValues: [
                  "Kirana",
                  "Medical",
                  "Apparel",
                  "Electronics",
                  "Mobile",
                  "FinancialService",
                  "Insurance",
                  "Digital"
                      "Agriculture",
                  "Education",
                  "Computer",
                  "Tour&Travel",
                  "Other"
                ],
                buttonTextStyle: ButtonTextStyle(
                    selectedColor: Color(0xffA8480B),
                    unSelectedColor: Color(0xffE1DFDD),
                    textStyle: TextStyle(fontSize: 16)),
                radioButtonValue: (value) {
                  print(value);
                },
                selectedColor: Colors.transparent,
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
    );
  });
}
