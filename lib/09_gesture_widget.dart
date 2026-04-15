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
          title: Text('Flutter 제스처 위젯'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('제스처 위젯 실습'),

            // 텍스트버튼
            TextButton(
              onPressed: {}{
                print('TextButton 클릭');
              },
              child: Text('텍스트버튼'),
            ),

            OutlinedButton(
              onPressed: {}{
                print('OutlineButton click');
              },
              child: Text(data)
          ],
        ),
      ),
    );
  }
}