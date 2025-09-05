import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'HomeScreen_money.dart';
import 'KYC_3.dart';
class KYC_2 extends StatelessWidget {
  const KYC_2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: KYC_2_1(),
    );
  }
}
class KYC_2_1 extends StatefulWidget {
  const KYC_2_1({Key? key}) : super(key: key);

  @override
  State<KYC_2_1> createState() => _KYC_2_1State();
}

class _KYC_2_1State extends State<KYC_2_1> {
  @override
  Widget build(BuildContext context) {
    final List<String> items = [
      'Item1',
      'Item2',
      'Item3',
      'Item4',
      'Item5',
      'Item6',
      'Item7',
      'Item8',
    ];
    String? selectedValue;
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0XffA8480B),
          elevation: 0,
          title: Text('KYC Verification',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen_money()));
            },
          )
      ),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffA8480B),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffA8480B),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 7,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0XffE8C3A7),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30,),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0XffFFFFFF),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Address Proof',style: TextStyle(color: Color(0Xff2B3448),fontWeight: FontWeight.w600,fontSize: 17,fontFamily: 'Urbanist'),),
                    SizedBox(height: 10,),
                    Text('Upload aadhar card or any other address proof like voter ID, Passport etc.',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                    Container(
                      height: 48,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: Colors.white,
                        border: Border.all(color: Color(0XffA8480B)),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          color: const Color(0xffF7F7F7),
                          border: Border.all(width: 0, color: Colors.white),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedValue,
                            hint: const Text('Aadhar Card'),
                            isExpanded: true,
                            icon: const Icon(Icons.arrow_drop_down, size: 30),
                            items: items.map((String item) {
                              return DropdownMenuItem<String>(
                                value: item,
                                child: Text(item),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedValue = value;
                              });
                            },
                          ),
                        ),
                      ),

                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              child: Center(child: Text('Front',style: TextStyle(color: Color(0Xff363636),fontSize: 10,fontFamily: 'Raleway'),)),
                            ),
                            DottedBorder(

                                child: Container(
                                  height: 97,
                                  width: 140,
                                  color: Colors.white,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 30,horizontal: 10),
                                    child: Image.asset('assets/uplode.png'),
                                  ),
                                )
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              child: Center(child: Text('Back',style: TextStyle(color: Color(0Xff363636),fontSize: 10,fontFamily: 'Raleway'),)),
                            ),
                            DottedBorder(

                                child: Container(
                                  height: 97,
                                  width: 140,
                                  color: Colors.white,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 30,horizontal: 10),
                                    child: Image.asset('assets/uplode.png'),
                                  ),
                                )
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              )
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Color(0XffA8480B),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(

                  shadowColor: Colors.transparent,
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => KYC_3()));
                },
                child: Center(
                  child: Text(
                    'VERIFY',
                    style: TextStyle(
                        fontFamily: 'Urbanist',
                        fontSize: 15,
                        color: const Color(0xffffffff),
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
