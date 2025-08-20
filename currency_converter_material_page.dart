import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; 




//1.Create a variable that stores the converted currency val
//2.create a function that multiplies the value by given by the text field with 81
//3.store the value in the variable that created
//4.Display the variable
class CurrencyConverterMaterialPage extends StatefulWidget{ //-> create a mutable for result updation
  const CurrencyConverterMaterialPage({super.key});
  
  
  @override
  State<CurrencyConverterMaterialPage> createState() => 
     _CurrencyConverterMaterialPageState();


  }//-> new class for state


class _CurrencyConverterMaterialPageState
   extends State<CurrencyConverterMaterialPage>{
    String fromCurrency = "INR";
    String toCurrency = "USD";
    double rate = 0.0;
    double total = 0.0;
    double result = 0; //-----> create variable
    final TextEditingController amountController = TextEditingController();//-- changed⚠️
    List<String> currencies =[]; // --->  for  return the value of txt field 
    

@override
  void initState(){
    super.initState();
    _getCurrencies();
    

  }
   Future<void> _getCurrencies()async{
    var response= await http.get(Uri.parse('https://api.exchangerate-api.com/v4/latest/INR'));

    var data = json.decode(response.body);
    setState(() {
      currencies = (data['rates'] as Map<String, dynamic>).keys.toList();
      rate = data['rates'][toCurrency];
    });
  }
   Future<void> _getRate()async{
    var response= await http.get(Uri.parse('https://api.exchangerate-api.com/v4/latest/$fromCurrency'));

    var data = json.decode(response.body);
    setState(() {   
      rate = data['rates'][toCurrency];
    });
  }
  void _swapCurrencies(){
    setState(() {
      String temp = fromCurrency;
      fromCurrency = toCurrency;
      toCurrency = temp;
      _getRate();
    });
  }
  void convert(){
  result = double.parse(amountController.text)*81;
  setState(() {});// rebuild the result value -> new reult
}
  





  @override
  void dispose() {                           //prev data leaks in apps
       amountController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context){
                           // Outline border-- Stable size no expansion while toching
    final border =  OutlineInputBorder( 
                borderSide: BorderSide(
                  width: 2.0,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.all(Radius.circular(60),)
              );
              
    return Scaffold(
      appBar:AppBar(
        backgroundColor:Colors.blueGrey,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Currency Converter",
          style: TextStyle(
            color: Colors.black,
            fontSize: 30,
            fontWeight: FontWeight.bold,
            // Actions --- exit,menu,top buttons .....
            //leading--- for pic
          ),
           )
        
      ) ,
      backgroundColor: Colors.blueGrey,
       body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              padding: const EdgeInsets.fromLTRB(10,30,10,0),
              margin:  const EdgeInsets.all(10),
               // int--> string integervalue.tostring()
          // string-->int int.parse(stringvalue)
              
              
            ),
          ),

          // padding or container ----  Resize or edit px size
          // Always  prefer container -- multiple widgets including padding,magin
          Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.fromLTRB(5, 50, 5, 10),  
            child: TextField(
              controller: amountController,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold
              ),
              decoration: InputDecoration(
                hintText: "Input amount to convert ",
                hintStyle: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.normal
                ),
                filled: true,
                fillColor: const Color.fromARGB(255, 255, 255, 255),
                focusedBorder: border,
                enabledBorder: border,
                
              ),
              // Only txt& decimal
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (value) {
                if(value != ''){
                  setState(() {
                    double amount = double.parse(value);
                    total = amount*rate;
                  });
                }
              },
            ),
          ),
          

          Container(
            margin: EdgeInsets.fromLTRB(5, 20, 5, 10),
            child: Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(width: 100,
                child: DropdownButton<String>(
                  value: fromCurrency,
                  isExpanded: true,
                  style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
                  dropdownColor:Color(0xFF4D5761),
                  items: currencies.map((String value){
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue){
                    setState(() {
                      fromCurrency = newValue!;
                      _getRate();
                    });
                  },
                ),
                ),
                IconButton(
                  onPressed: _swapCurrencies,
                  icon: Icon(
                    Icons.swap_horiz,
                    size: 40,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: DropdownButton<String>(
                  value: toCurrency,
                  isExpanded: true,
                  style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
                  dropdownColor: Color(0xFF4D5761),
                  items: currencies.map((String value){
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue){
                    setState(() {
                      toCurrency = newValue!;
                      _getRate();
                    });
                  },
                ),
                ),
                
              ]
            ),
            ),
          ),
          SizedBox(height: 10),
          Text("Rate $rate",
          style:TextStyle(
            fontSize: 20,
            color: Colors.white,
          ),
          ),
          SizedBox(height: 20,),
          Text(total.toStringAsFixed(3),
          style: TextStyle(
            color: const Color.fromARGB(255, 0, 0, 0),
            fontSize: 40,
          ),
          ),
          
        
        ],
       ),
       ),
         
    );

  }
}



