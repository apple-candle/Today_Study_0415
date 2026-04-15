import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter 레이아웃 위젯'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('배치 관련 위젯 실습'),

            //center : 위젯을 가운대로 배치하는 위젯
            Center(
              child: Text(
                'hello world',
                style: TextStyle(
                  fontSize: 16
                ),
              ),
            ),

            Center(
              child: Image.asset('images/gal1.png'),
            ),

            //Row : 위젯을 가로로 배치하는 위젯
            Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.green,
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                )
              ]
            ),

            // Column : 위젯을 세로로 배치하는 위젯
            Column(
              children: [
                Container(width: 100, height: 100, color: Colors.yellow),
                Container(width: 100, height: 100, color: Colors.orange), 
                Container(width: 100, height: 100, color: Colors.green), 
              ],
            ),

            // Row/Column 응용
            Row(
              children: [
                Column(
                  children: [
                    Text('갈매기1'),
                    Image.asset('images/gal1.png')
                  ],
                ),
                Column(
                  children: [
                    Text('갈매기2'),
                    Image.asset('images/gal2.png')
                  ],
                ),
                Column(
                  children: [
                    Text('야경'),
                    Image.asset('images/night.png')
                  ],
                )
              ],
            ),

            Container(
              width: 400,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(width: 1)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,    // Row의 기본 정렬 방향은 가로, 따라서 mainAxis는 가로방향
                crossAxisAlignment: CrossAxisAlignment.stretch, // Row의 기본 정렬 방향은 가로, 따라서 crossAxis는 세로방향
                children: [
                  Container(width: 100, height: 100, color: Colors.red,),
                  Container(width: 100, height: 100, color: Colors.green,),
                  Container(width: 100, height: 100, color: Colors.blue,)
                ],
              ),
            ),

            // Stack : 위젯을 겹쳐서 배치하는 위젯
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  color: Colors.red,
                ),
                Container(
                  width: 150,
                  height: 150,
                  color: Colors.red,
                ),
                Container(
                  width: 150,
                  height: 150,
                  color: Colors.red,
                ),
                Text(
                  '위젯 겹치기'
                ),

                // IndexedStack : 위젯을 겹쳐서 배치하고 인덱스로 화면 전환하는 위젯
                IndexedStack(
                  index: 1, // 인덱스 번호를 바꿔가면서 확인할 것
                  children: [
                    Text('첫번째 텍스트 위젯', style: TextStyle(fontSize: 32)),
                    Text('두번째 텍스트 위젯', style: TextStyle(fontSize: 32)),
                    Text('세번째 텍스트 위젯', style: TextStyle(fontSize: 32)),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}