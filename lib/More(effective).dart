import 'package:accordion/accordion.dart';
import 'package:accordion/accordion_section.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'Business_Card.dart';
import 'Edit_Profile.dart';
import 'Social_Graphics.dart';
import 'cashbook.dart';
class More_effective extends StatelessWidget {
  const More_effective({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: More_effective2(),
    );
  }
}
class More_effective2 extends StatefulWidget {
  const More_effective2({Key? key}) : super(key: key);

  @override
  State<More_effective2> createState() => _More_effective2State();
}

class _More_effective2State extends State<More_effective2> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // decoration:  BoxDecoration(
      //   image: DecorationImage(
      //       image: AssetImage(
      //         "assets/Gray Tree.png"
      //       ),
      //     // fit: BoxFit.fitHeight
      //      ),
      // ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          //leading: IconButton(onPressed: (){}, icon: icon),
          title: Text('Main Profile',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
        ),
        body: SingleChildScrollView(
          child: Column(
              children: [
            ListTile(
                title: Text(
                  'Jitendra gohil',
                  style: TextStyle(color: Color(0xff2B3448), fontSize: 18),
                ),
                subtitle: Text('5 minutes ago'),
                leading: CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xffffffff),
                  child: Text(
                    'JG',
                    style: TextStyle(color: Color(0xffA8480B)),
                  ),
                ),
                trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white, // instead of primary
                      side: BorderSide(color: Color(0xffA8480B)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => editprofile1()));
                    },
                    child: Text(
                      'Edit',
                      style: TextStyle(color: Color(0xffA8480B)),
                    ))

            ),

                GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=> cashbook()));
                  },
                  child: Container(
                    height: 130,
                    width: 127,
                    //  height: MediaQuery.of(context).size.height*0.5,
                    // width: MediaQuery.of(context).size.width*0.5,
                    decoration: BoxDecoration(
                      boxShadow: [BoxShadow(blurRadius: 4, color: Color(0xffCCDFF2))],
                      color: Color(0xffFFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.menu_book,color: Colors.green,size: 52,),
                           // Image.asset('assets/Vector (23).png',scale: 1.5,),
                            Text(
                              'Cashbook',
                              style: TextStyle(
                                  color: Color(0xff3D3D3D),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                ),
                Baseline(
                  baseline: 40,
                  baselineType: TextBaseline.alphabetic,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: (){
                            _businesscard(context);
                          },
                          child: Container(
                            height: 130,
                            width: 127,
                            //  height: MediaQuery.of(context).size.height*0.5,
                            // width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(blurRadius: 4, color: Color(0xffCCDFF2))
                              ],
                              color: Color(0xffFFFFFF),
                              shape: BoxShape.circle,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                
                                 Image.asset('assets/Vector (18).png',scale: 2.5,),
                                Text(
                                  'Business\nCard',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Color(0xff3D3D3D),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            _SocialGraphics(context);
                          },
                          child: Container(
                            height: 130,
                            width: 127,
                            //  height: MediaQuery.of(context).size.height*0.5,
                            // width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(blurRadius: 4, color: Color(0xffCCDFF2))
                              ],
                              color: Color(0xffFFFFFF),
                              shape: BoxShape.circle,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                
                                 Image.asset('assets/Vector (24).png',scale: 2.5,),
                                Text(
                                  'Social\nGraphics',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Color(0xff3D3D3D),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // SizedBox(
                //   height: 30,
                // ),
                Container(
                  // margin: EdgeInsets.only(top: 50),
                  color: Colors.white,
                  child: SingleChildScrollView(
                    child: Column(
                        children: [
                        Accordion(
                            maxOpenSections: 2,
                            headerBackgroundColorOpened: Colors.white,
                            scaleWhenAnimating: true,
                            openAndCloseAnimation: true,
                            headerPadding:
                            const EdgeInsets.symmetric(vertical: 7, horizontal: 15),
                        children: [
                          AccordionSection(
                            isOpen: false,
                            rightIcon: Icon(Icons.arrow_drop_down,color: Color(0XffA8480B),),
                            leftIcon:CircleAvatar(child: Icon(Icons.settings,color: Colors.white,) ,backgroundColor: Color(0xffA8480B),),
                            headerBackgroundColor: Colors.white,
                            headerBackgroundColorOpened: Colors.white,
                            header: Text('Settings', style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                            content: Column(
                              children: [
                                ListTile(
                                  title: Text('Recycle Bin',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('App Lock',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('Back Infomation',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('App Update',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                              ],
                            ),
                            // content: Text(_loremIpsum, style: _contentStyle),
                            // contentHorizontalPadding: 20,
                            // contentBorderWidth: 1,
                            // onOpenSection: () => print('onOpenSection ...'),
                            // onCloseSection: () => print('onCloseSection ...'),
                            contentHorizontalPadding: 0,
                            contentBorderWidth: 0,
                          ),
                          AccordionSection(
                            isOpen: false,
                            rightIcon: Icon(Icons.arrow_drop_down,color: Color(0XffA8480B),),
                            leftIcon:CircleAvatar(child: Icon(Icons.help_outline_outlined,color: Colors.white ),backgroundColor: Color(0XffA8480B),),
                            headerBackgroundColor: Colors.white,
                            headerBackgroundColorOpened: Colors.white,
                            header: Text('Help & Support', style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                            content: Column(
                              children: [
                                ListTile(
                                  title: Text('Help on WhatsApp',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('Call Us',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                              ],
                            ),
                            // content: Text(_loremIpsum, style: _contentStyle),
                            // contentHorizontalPadding: 20,
                            // contentBorderWidth: 1,
                            // onOpenSection: () => print('onOpenSection ...'),
                            // onCloseSection: () => print('onCloseSection ...'),
                            contentHorizontalPadding: 0,
                            contentBorderWidth: 0,
                          ),
                          AccordionSection(
                            isOpen: false,
                            rightIcon: Icon(Icons.arrow_drop_down,color: Color(0XffA8480B),),
                            leftIcon:CircleAvatar(child: Icon(Icons.info_outline_rounded,color: Colors.white,), backgroundColor: Color(0XffA8480B),),
                            headerBackgroundColor: Colors.white,
                            headerBackgroundColorOpened: Colors.white,
                            header: Text('About Us', style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                            content: Column(
                              children: [
                                ListTile(
                                  title: Text('About Hisab Pustika',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('Privacy Policy',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                ListTile(
                                  title: Text('Terms & conditions',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                  trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                ),
                                // ListTile(
                                //   title: Text('App Update',style: TextStyle(fontSize: 17,fontFamily: 'Urbanist',color: Color(0Xff2B3448)),),
                                //   trailing: Icon(Icons.navigate_next,color: Color(0XffA8480B),),
                                // ),
                              ],
                            ),
                            // content: Text(_loremIpsum, style: _contentStyle),
                            // contentHorizontalPadding: 20,
                            // contentBorderWidth: 1,
                            // onOpenSection: () => print('onOpenSection ...'),
                            // onCloseSection: () => print('onCloseSection ...'),
                            contentHorizontalPadding: 0,
                            contentBorderWidth: 0,
                          ),
                        ])
                      // ListTile(
                      //     title: Text(
                      //       'Settings',
                      //       style: TextStyle(color: Color(0xff2B3448), fontSize: 18),
                      //     ),
                      //     leading: CircleAvatar(
                      //       radius: 20,
                      //       backgroundColor: Color(0xffA8480B),
                      //       child: Image.asset('assets/Vector (13).png'),
                      //     ),
                      //     trailing: IconButton(
                      //       icon: Icon(
                      //         Icons.arrow_forward_ios_outlined,
                      //         color: Color(0XffA8480B),
                      //       ),
                      //       onPressed: () {},
                      //     )),
                      // ListTile(
                      //     title: Text(
                      //       'Help & Support',
                      //       style: TextStyle(color: Color(0xff2B3448), fontSize: 18),
                      //     ),
                      //     leading: CircleAvatar(
                      //       radius: 20,
                      //       backgroundColor: Color(0xffA8480B),
                      //       child: Image.asset('assets/Vector (14).png'),
                      //     ),
                      //     trailing: IconButton(
                      //       icon: Icon(
                      //         Icons.arrow_forward_ios_outlined,
                      //         color: Color(0XffA8480B),
                      //       ),
                      //       onPressed: () {},
                      //     )),
                      // ListTile(
                      //     title: Text(
                      //       'About Us',
                      //       style: TextStyle(color: Color(0xff2B3448), fontSize: 18),
                      //     ),
                      //     leading: CircleAvatar(
                      //       radius: 20,
                      //       backgroundColor: Color(0xffA8480B),
                      //       // child: Image.asset('assets/Vector (6).png'),
                      //     ),
                      //     trailing: IconButton(
                      //       icon: Icon(
                      //         Icons.arrow_forward_ios_outlined,
                      //         color: Color(0XffA8480B),
                      //       ),
                      //       onPressed: () {},
                      //     )),
                    ]),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'SAVE PAPER GO DIGITAL',
                  style: TextStyle(
                      fontSize: 25,
                      color: Color(0xffA8480B),
                      fontWeight: FontWeight.bold),
                )

          ]),
        ),
      ),
    );
  }
}
void _businesscard(BuildContext context) {
  List<Widget> items = [
    Image.asset('assets/Front.png'),
    Image.asset('assets/Front.png'),
    Image.asset('assets/Front.png'),
    Image.asset('assets/Front.png'),
  ];
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        'Business Card',
                        style: TextStyle(
                            fontSize: 17,
                            color: Color(0XffA8480B),
                            fontWeight: FontWeight.bold),
                      ),
                    ),

                    // Container(
                    //   width: 90,
                    //   height: 30,
                    //   color: Color(0XffA8480B),

                    //   child: Center(
                    //     child: Text('Edit',style: TextStyle(color: Color(0xffFFFFFF),fontSize: 15),)),

                    // )
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffA8480B), // instead of primary

                           ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => Business_Card()));
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/ep_edit.png',
                              color: const Color(0xffFFFFFF),
                            ),
                            const Text('Edit'),
                          ],
                        ))
                  ],
                ),
                Divider(),
                CarouselSlider(
                    items: items,
                    options: CarouselOptions(
                      height: 200,
                      aspectRatio: 16 / 9,
                      viewportFraction: 0.8,
                      initialPage: 0,
                      enableInfiniteScroll: true,
                      reverse: false,
                      autoPlay: false,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                    )),
                // ListView.builder(
                //   scrollDirection: Axis.horizontal,
                //   shrinkWrap: true,
                //   // primary: false,
                //   padding: EdgeInsets.all(5),
                //   itemCount: 5,
                //   itemBuilder: (context, index) =>
                //       Image.asset('assets/Front.png'),
                // ),
                Row(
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
                              child:  Image.asset('assets/whatsapp.png'),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      });
}
void _SocialGraphics(BuildContext context) {
  List<Widget> items = [
    Image.asset('assets/1 279.png'),
    Image.asset('assets/1 279.png'),
    Image.asset('assets/1 279.png'),
    Image.asset('assets/1 279.png'),
  ];
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 320,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          width: double.infinity,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Social Graphics',
                      style: TextStyle(
                          fontSize: 17,
                          color: Color(0XffA8480B),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xffA8480B)
                      ),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => Social_Graphics()));
                      },
                      child: Row(
                        children: [
                          Image.asset('assets/ep_edit.png'),
                          Text('Edit'),
                        ],
                      ))
                ]),
                Divider(),
                CarouselSlider(
                    items: items,
                    options: CarouselOptions(
                      height: 200,
                      aspectRatio: 16 / 9,
                      viewportFraction: 0.6,
                      initialPage: 0,
                      enableInfiniteScroll: true,
                      reverse: false,
                      autoPlay: false,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                    )),

                Row(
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
              ]),

        );
      }

  );
}