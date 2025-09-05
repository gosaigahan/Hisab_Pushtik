import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import 'Sign_up_1.dart';
import 'bottom_navbar.dart';

class sinup3 extends StatelessWidget {
  const sinup3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: sinup2(),
    );
  }
}

class sinup2 extends StatefulWidget {
  const sinup2({Key? key}) : super(key: key);

  @override
  State<sinup2> createState() => _sinup2State();
}

class _sinup2State extends State<sinup2> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          title: Text(
            'Enter your infomation',
            style: TextStyle(color: Color(0xffA8480B)),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
              color: Color(0XffA8480B),
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => signup1()));
            },
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              Center(
                child: Container(height: 236,child: Image.asset('assets/logo.png')),
              ),
              SizedBox(height: 29,),
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(8)),
                child: TextFormField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Full name ",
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
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(8)),
                child: TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Email ",
                      hintStyle: TextStyle(color: Color(0xff8391A1)),
                      fillColor: Color(0xFFEEEEEE),
                      filled: true
                    // labelText: "user password",
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(8)),
                child: TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Zip code ",
                      hintStyle: TextStyle(color: Color(0xff8391A1)),
                      fillColor: Color(0xFFEEEEEE),
                      filled: true
                    // labelText: "user password",
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(8)),
                child: TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Confirm password ",
                      hintStyle: TextStyle(color: Color(0xff8391A1)),
                      fillColor: Color(0xFFEEEEEE),
                      filled: true
                    // labelText: "user password",
                  ),
                ),
              ),
              SizedBox(
                height: 35,
              ),
              Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XffA8480B),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                     
                    shadowColor: Colors.transparent,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => bottom_navbar()));
                  },
                  child: Center(
                    child: Text(
                      'Agree and Register',
                      style: TextStyle(
                          fontFamily: 'Urbanist',
                          fontSize: 15,
                          color: const Color(0xffffffff),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 15,
              )
            ]),
          ),
        ));
  }
}