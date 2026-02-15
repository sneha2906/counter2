import 'package:flutter/material.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override

  Widget build(BuildContext context){
    return MaterialApp(
      home:MyScreen(),
    );
  }
}
class MyScreen extends StatefulWidget{
  @override

  State<MyScreen> createState()=>_MyScreenState();
}

class _MyScreenState extends State<MyScreen>{
  int count=0;
  void inc(){
    if(count<10){
    setState(() {
      count++;
    }
    );
  }
  }
  void dec(){
    if(count>0){
    setState(() {
      count--;
    }
    );
    }
  }

    @override      
    Widget build(BuildContext Context){
      return Scaffold(
        appBar: AppBar(title:Text("My Counter"),
        backgroundColor: Colors.pinkAccent[100],
        ),

        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
             Text(
              count.toString(),
              style:TextStyle(fontSize:40),
             ),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
             ElevatedButton(onPressed: inc, child: Icon(Icons.add),
             ),
             SizedBox(width:12),
             ElevatedButton(onPressed: dec, child: Icon(Icons.remove),
             ),
              ],
             ),
            ],
            
          ),
        )
      );
    }
  }
