import 'package:carousel_slider/carousel_slider.dart';
import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'More(effective).dart';
class Social_Graphics extends StatelessWidget {
  const Social_Graphics({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Social_Graphics_2(),
    );
  }
}
class Social_Graphics_2 extends StatefulWidget {
  const Social_Graphics_2({Key? key}) : super(key: key);

  @override
  State<Social_Graphics_2> createState() => _Social_Graphics_2State();
}

class _Social_Graphics_2State extends State<Social_Graphics_2> {
  final controller =PageController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  // final carouselController = CarouselController();
  // @override
  // void dispose() {
  //   CarouselController.dispose();
  //   super.dispose();
  // }
  Widget build(BuildContext context) {
    // List<Widget> items = [
    //   Image.asset('assets/1 279.png'),
    //   Image.asset('assets/1 279.png'),
    //   Image.asset('assets/1 279.png'),
    //   Image.asset('assets/1 279.png'),
    // ];
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xffA8480B),
          title: Text(
            'Social Graphics',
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
      body: Column(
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
                    'Website',
                    style: TextStyle(color: Color(0xff8391A1), fontSize: 12),
                  ),
                  subtitle: Text(
                    'www.mechodal.com',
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
              ],
            ),
          )
          // CarouselSlider(
          //   carouselController: CarouselController,
          //     items: items,
          //     options: CarouselOptions(
          //       height: 200,
          //       aspectRatio: 16 / 9,
          //       viewportFraction: 0.5,
          //       initialPage: 0,
          //       enableInfiniteScroll: true,
          //       reverse: false,
          //       autoPlay: false,
          //       enlargeCenterPage: true,
          //       scrollDirection: Axis.horizontal,
          //     )),
        ],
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
                      child:  Image.asset("assets/whatsapp.png")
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
                      backgroundColor: Color(0xffA8480B),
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
                      backgroundColor: Color(0xffA8480B),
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

