import 'package:flutter/material.dart';

void main(){

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter 나머지 위젯'),
        ),
        body: Column(
          crossAxisAlignment:  CrossAxisAlignment.start,
          children: [
            Text('Flutter 나머지 위젯 실습'),

            // Expended : 비율로 크기 설정하는 위젯
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    width: 50,
                    height: 100,
                    color: Colors.red,
                  )
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    width: 50,
                    height: 100,
                    color: Colors.red,
                  )
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    width: 50,
                    height: 100,
                    color: Colors.red,
                  )
                )
              ],
            ),

            // Card
            Card(
              elevation: 5, // 그림자 두께
              color: Colors.yellow,
              shape: RoundedRectangleBorder( // 모서리 라운드 백엔드
                borderRadius: BorderRadius.circular(16)
              ),
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16)),
            ),

            // spacer
            Row(
              children: [
                Icon(Icons.html, size: 50,),
                Spacer(),
                Icon(Icons.css, size: 50,),
                Spacer(flex: 2,),
                Icon(Icons.javascript, size: 50,),
              ],
            ),

            // SizedBox
            SizedBox(
              width: 300,
              height: 100,
              child: Container(
                color: Colors.blue,
              ),
            ),

            // SingleChildScrollView
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    width: 400,
                    height: 200,
                    color: Colors.red,
                    child: Text('1'),
                  ),
                  Container(
                    width: 400,
                    height: 200,
                    color: Colors.blue,
                    child: Text('2'),
                  ),
                  Container(
                    width: 400,
                    height: 200,
                    color: Colors.green,
                    child: Text('3'),
                  ),
                ] 
              ),
            )
          ],
        ),
      ),
    )
  }
}