import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}
class MyHomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(image:
          DecorationImage(image: AssetImage("Assets/images/pexels-italo-melo-881954-2379004.jpg"),fit: BoxFit.cover,opacity: 0.6,)
            // color: Colors.deepPurple,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('tojlkdskjflkdsj ldskflk')

            ],
          ),
        ),
      ),
    );
  }
}
