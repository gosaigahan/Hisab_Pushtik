import 'dart:async';

import 'package:flutter/material.dart';

import 'Login.dart';
class playscreen extends StatelessWidget {
  const playscreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: playscreen_2(),
    );
  }
}

class playscreen_2 extends StatefulWidget {
  const playscreen_2({Key? key}) : super(key: key);

  @override
  State<playscreen_2> createState() => _playscreen_2State();
}


class _playscreen_2State extends State<playscreen_2> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2),()=>Navigator.of(context).push(MaterialPageRoute(builder: (context)=>login())));
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset('assets/logo.png'),
      ),
    );
  }
}