import 'package:flutter/material.dart';
import 'MainScreen.dart';

void main(){
  runApp(const FurnitureApp());
}
class FurnitureApp extends StatelessWidget {
  const FurnitureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home:  MainScreenWidget(),
            debugShowCheckedModeBanner: false
    );
  }
}


