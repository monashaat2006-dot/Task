import 'package:flutter/material.dart';
import 'package:new_task/home.dart';

void main() {
  runApp(resturant());
}

class resturant extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
