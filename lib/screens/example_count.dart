import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/provider/count_provider.dart';

class ExampleCount extends StatefulWidget {
  const ExampleCount({super.key});

  @override
  State<ExampleCount> createState() => _ExampleCountState();
}

class _ExampleCountState extends State<ExampleCount> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final countProvider=Provider.of<CountProvider>(context,listen: false);
    Timer.periodic(Duration(seconds: 2), (timer){
      countProvider.setCount();

    });
  }

  @override
  Widget build(BuildContext context) {
    print('build');
    final countProvider=Provider.of<CountProvider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: Text('Provider Count')),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Consumer<CountProvider>(builder: (context,value,child){
          return  Center(child: Text(value.count.toString(),style: TextStyle(fontSize: 60),));

        }),
        ],

      ),
floatingActionButton: FloatingActionButton(
    onPressed: (){
countProvider.setCount();
},
child: Icon(Icons.add),
),
    );
  }
}
