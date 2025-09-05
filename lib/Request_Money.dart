import 'package:flutter/material.dart';

import 'HomeScreen_money.dart';
class Request_Money extends StatelessWidget {
  const Request_Money({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Request_Money_2(),
    );
  }
}
class Request_Money_2 extends StatefulWidget {
  const Request_Money_2({Key? key}) : super(key: key);

  @override
  State<Request_Money_2> createState() => _Request_Money_2State();
}

class _Request_Money_2State extends State<Request_Money_2> with TickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    TabController _tabController= TabController(length: 2, vsync: this);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0XffA8480B),
        elevation: 0,
        title: Text('Request Money',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_outlined,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen_money()));
            },
          )
      ),
      body: Column(
        children: [
          Container(
            color: Color(0XffFFFFFF),
            child: TabBar(
              indicatorPadding: EdgeInsets.symmetric(horizontal:15,),
              labelColor: Color(0xffA8480B),//<-- selected text color
              indicatorColor: Color(0xffA8480B),
              //indicatorSize: TabBarIndicatorSize.label,
              unselectedLabelColor: Color(0XffA8480B),
              controller: _tabController,
              labelStyle: TextStyle(color: Color(0XffA8480B),fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Urbanist'),
              tabs: [
                Tab(child: Text('Customers'),),
                Tab(child: Text('Contacts'),),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
                controller: _tabController,
                children:[
                  Customers(),
                  Contacts()
                ]
            ),
          ),
        ],
      ),
    );
  }
}
Customers(){
  return Builder(
      builder: (context) {
        return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15,),
                Container(
                  height: 40,
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                      border: Border.all(
                        color: Color(0XffCCDFF2),
                      )
                  ),
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search,color: Color(0XffBBBBBB),),
                      fillColor: Colors.white,
                      hintStyle: TextStyle(fontSize: 16,color: Color(0XffBBBBBB)),
                      hintText: 'Search Customer',
                      border: InputBorder.none,
                      // border: OutlineInputBorder(
                      //   borderSide: BorderSide(
                      //     color: Color(0XffCCDFF2),
                      //   )
                      // )
                    ),
                  ),
                ),

                ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  padding: EdgeInsets.all(5),
                  itemCount: 5,
                  itemBuilder: (context,index)=>GetRequest(),
                ),

              ],
            );
      }
  );
}
Contacts(){
  return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15,),
            Container(
              height: 40,
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.white,
                  border: Border.all(
                    color: Color(0XffBBBBBB),
                  )
              ),
              child: TextFormField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search,color: Color(0XffBBBBBB),),
                  fillColor: Colors.white,
                  hintStyle: TextStyle(fontSize: 16,color: Color(0XffBBBBBB)),
                  hintText: 'Search Customer',
                  border: InputBorder.none,
                  // border: OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //     color: Color(0XffCCDFF2),
                  //   )
                  // )
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              primary: false,
              padding: EdgeInsets.all(5),
              itemCount: 5,
              itemBuilder: (context,index)=>GetRequest(),
            ),

          ],
        );
      }
  );
}
GetRequest(){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  child: Text('JG',style: TextStyle(color: Color(0XffA8480B),fontWeight: FontWeight.w500),),
                  backgroundColor: Color(0XffF3F3F3),
                ),
                SizedBox(width: 10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Jitendra gohil',style: TextStyle(color: Color(0Xff2B3448),fontSize: 16,fontFamily: 'Urbanist'),),
                    Text('5 minutes ago',style: TextStyle(color: Color(0Xff8391A1),fontSize: 12,fontFamily: 'Urbanist'),),
                  ],
                )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹ 12',style: TextStyle(color: Color(0XffEA4335),fontSize: 16,fontFamily: 'Urbanist',fontWeight: FontWeight.w500),),
                Text('Request',style: TextStyle(color: Color(0Xff002066),fontSize: 13,fontFamily: 'Urbanist'),),
              ],
            )
          ],
        ),
      ),
      Divider()
    ],
  );
}