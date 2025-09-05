import 'package:flutter/material.dart';
import 'Login.dart';
import 'Sign_up_2.dart';

class signup1 extends StatelessWidget {
  const signup1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text(
              'Create Account',
              style: TextStyle(color: Color(0xffA8480B)),
            ),
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_outlined,
                color: Color(0XffA8480B),
              ),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>login()));
              },
            ),
          ),
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: Column(children: [
                Center(
                  child: Container(height: 298,child: Image.asset('assets/logo.png')),
                ),
                SizedBox(height: 30,),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter mobile number ",hintStyle: TextStyle(color: Color(0xff8391A1)),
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
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Enter OTP ",hintStyle: TextStyle(color: Color(0xff8391A1)),
                        fillColor: Color(0xFFEEEEEE),
                        filled: true
                      // labelText: "user password",
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){}, child: Text('Resend OTP',style: TextStyle(color: Color(0xff5874AC)),)),
                  ],
                ),
                SizedBox(
                  height: 10,),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0XffA8480B),

                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    
                      shadowColor: Colors.transparent,),
                    onPressed: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>sinup2()));
                    },
                    child: Center(
                      child: Text(
                        'Verify OTP',
                        style: TextStyle(
                            fontFamily: 'Urbanist',
                            fontSize: 15,
                            color: const Color(0xffffffff),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Have an account?'),
                    TextButton(onPressed: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>login()));
                    }, child: Text('Login Now',style: TextStyle(color: Color(0xffA8480B)),))
                  ],
                ),
                SizedBox(height: 15,),
              ]),
            ),
          )),
    );
  }
}