import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter 레이아웃 위젯'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('위치 설정 관련 위젯 실습'),

            //Align : 자식 위젯을 부모 위젯에서 정렬시키는 위젯
            Container(
              width: double.infinity, // 가로폭 100%
              height: 200,
              color: Colors.red.withValues(alpha: 0.5),
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                  child: Center(child: Text('Align')),
                ),
              ),
            ),

            // FractionalOffset
            Container(
              width: double.infinity, // 가로폭 100%
              height: 200,
              color: Colors.green.withValues(alpha: 0.5),
              child: Align(
                alignment: FractionalOffset(0.5, 0.5), // (0, 0) : 왼쪽 상단, (1, 1) : 오른쪽 상단
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                  child: Center(child: Text('Align')),
                ),
              ),
            ),

            // Positioned : 부모 컨테이너의 위치값으로 배치, 반드시 Stack 위젯 하위에서 사용됨

            Container(
              width: double.infinity,
              height: 200,
              color: Colors.yellow.withValues(alpha: 0.5),
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.red,
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.red,
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}