import 'dart:ui';

import 'package:flutter/material.dart';


import 'HomeScreen.dart';
import 'Sign_up_1.dart';
import 'bottom_navbar.dart';


class login2 extends StatelessWidget {
  const login2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: login(),
    );
  }
}

class login extends StatefulWidget {
  const login({Key? key}) : super(key: key);

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text(
              'Login your Account',
              style: TextStyle(color: Color(0xffA8480B)),
            ),
            // leading: IconButton(
            //   icon: Icon(
            //     Icons.arrow_back_ios_outlined,
            //     color: Color(0XffA8480B),
            //   ),
            //   onPressed: () {},
            // ),
          ),
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: Column(children: [
                Center(
                  child: Container(height:298,child: Image.asset('assets/logo.png')),
                ),
                SizedBox(height: 30,),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Enter your email",
                        hintStyle: TextStyle(color: Color(0xff8391A1)),
                        fillColor: Color(0xFFEEEEEE),
                        filled: true,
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
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.visibility,color: Color(0xffE8C3A7),),
                        hintText: "Enter your password ",
                        hintStyle: TextStyle(color: Color(0xff8391A1)),
                        fillColor: Color(0xFFEEEEEE),
                        filled: true
                      // labelText: "user password",
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: () {}, child: Text('Forgot Password?',style: TextStyle(color: Color(0xff5874AC)),)),
                  ],
                ),
                SizedBox(height: 10,),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => bottom_navbar()));
                  },
                  child: Container(
                    width: 500,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0XffA8480B),
                    ),
                    child: Center(
                      child: Text(
                        'Login',
                        style: TextStyle(
                            fontFamily: 'Urbanist',
                            fontSize: 15,
                            color: const Color(0xffffffff),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    // child: ElevatedButton(
                    //   style: ElevatedButton.styleFrom(
                    //
                    //     shadowColor: Colors.transparent,
                    //   ),
                    //   onPressed: () {
                    //     Navigator.of(context).push(MaterialPageRoute(builder: (context) => bottom_navbar()));
                    //   },
                    //   child: Center(
                    //     child: ,
                    //   ),
                    // ),

                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Text(
                  'Or',
                  style: TextStyle(color: Color(0xff8391A1)),
                ),
                SizedBox(
                  height: 8,
                ),
                MaterialButton(
                  height: 48,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/logo googleg 48dp.png'),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        "Login with Google",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color.fromARGB(255, 143, 130, 130),
                        ),
                      ),
                    ],
                  ),
                  color: Color.fromARGB(255, 255, 253, 252),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Dont have an account?'),
                    TextButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => signup1()));
                        },
                        child: Text(
                          'Create New Account',
                          style: TextStyle(color: Color(0xffA8480B)),
                        ))
                  ],
                ),
                SizedBox(height: 15,),
              ]),
            ),
          ),
        ));
  }

}