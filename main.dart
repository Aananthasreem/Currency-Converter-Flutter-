import 'package:currency_conv/currency_converter_material_page.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());// const- increase performance 
}

   //Types of widgets
   //1.StatelessWidget-- cant change immutable
   //2.Statefull widget--  change, mutable
  
   // 1.Material design--- google
   //2.cupertino Design-- apple

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override 
  Widget build(BuildContext context){
    return const MaterialApp(
      home: CurrencyConverterMaterialPage()
     
    );
  }
}