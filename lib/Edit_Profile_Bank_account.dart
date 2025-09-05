

import 'package:flutter/material.dart';

import 'Edit_Profile.dart';

class BANKACCOUNT1 extends StatelessWidget {
  const BANKACCOUNT1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BANKACCOUNT(),
    );
  }
}

class BANKACCOUNT extends StatefulWidget {
  const BANKACCOUNT({Key? key}) : super(key: key);

  @override
  State<BANKACCOUNT> createState() => _BANKACCOUNTState();
}

class _BANKACCOUNTState extends State<BANKACCOUNT> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffA8480B),
        title: Text('Add Bank Account'),
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_outlined,),onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => editprofile1()));
        },),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: 70,
                ),
                Center(
                  child: Text('ADD BANK ACCOUNT',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700),),

                ),
                SizedBox(
                  height: 5,
                ),
                Center(
                  child: Text('Rewards & Payment you receive will be \n      transferred to your bank account',style: TextStyle(color: Color(0xff8391A1)),),
                ),
                SizedBox(
                  height: 35,
                ),
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,

                          hintText: 'Account holder name',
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
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'IFSC code',
                          hintStyle:
                          TextStyle(color: Color(0xff8391A1), fontSize: 14),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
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
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Account number',
                          hintStyle:
                          TextStyle(color: Color(0xff8391A1), fontSize: 14),
                          fillColor: Color(0xFFEEEEEE),
                          filled: true)),
                ),
                SizedBox(
                  height: 50,
                ),
                Center(
                  child: Text('All payment are 1000% Safe and Secure on \n Hisab Pustika',style: TextStyle(color: Color(0xff8391A1)),),
                ),
              ],
            ),


            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XffA8480B),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                     
                    shadowColor: Colors.transparent,
                  ),
                  onPressed: () {},
                  child: Center(
                    child: Text(
                      'Verify',
                      style: TextStyle(
                          fontSize: 16,
                          color: const Color(0xffffffff),
                          fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}