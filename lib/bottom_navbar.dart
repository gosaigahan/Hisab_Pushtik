import 'package:flutter/material.dart';

import 'HomeScreen.dart';
import 'HomeScreen_money.dart';
import 'More(effective).dart';
import 'Product.dart';
class bottom_navbar extends StatelessWidget {
  const bottom_navbar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return bottom_navbar_2();
  }
}
class bottom_navbar_2 extends StatefulWidget {
  const bottom_navbar_2({Key? key}) : super(key: key);

  @override
  State<bottom_navbar_2> createState() => _bottom_navbar_2State();
}

class _bottom_navbar_2State extends State<bottom_navbar_2> {
  int _currentIndex = 0;
  final List<Widget> _children = [
    HomeScreen(),
    HomeScreen_money(),
    Product(),
    More_effective(),
  ];
  void ontappedBar(int index)
  {
    setState(() {
      _currentIndex=index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XffFFFFFf),
      body: _children[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 25,
          currentIndex: _currentIndex,
          selectedFontSize: 13,
          selectedLabelStyle: TextStyle(fontFamily: 'Urbanist',fontWeight: FontWeight.w500),
          unselectedFontSize: 13,
          unselectedLabelStyle: TextStyle(fontFamily: 'Urbanist',fontWeight: FontWeight.w500),
          selectedItemColor: Color(0XffA8480B),
          showUnselectedLabels: true,
          unselectedItemColor: Color(0XffD9D9D9) ,
          onTap: ontappedBar,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
                icon:Image.asset('assets/Vector (17).png',scale: 4,color: Color(0XffD9D9D9),),
                activeIcon: Image.asset('assets/Vector (17).png',scale: 4,),
                label: 'Parties'
            ),
            BottomNavigationBarItem(
                icon:Image.asset('assets/Group 34.png',scale: 4),
                activeIcon: Image.asset('assets/Group 33.png',scale: 4,),
                label: 'Money'
            ),
            BottomNavigationBarItem(
                icon:Image.asset('assets/Group (4).png',scale: 4),
                activeIcon: Image.asset('assets/Group (3).png',scale: 4),
                label: 'Product'
            ),
            BottomNavigationBarItem(
                icon:Image.asset('assets/Vector (21).png',scale: 4,),
                activeIcon: Image.asset('assets/Vector (20).png',scale: 4),
                label: 'More'
            ),
          ]
      ),
    );
  }
}
