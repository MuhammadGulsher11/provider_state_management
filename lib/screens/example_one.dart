import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/provider/example_one_provider.dart';

class ExampleOne extends StatefulWidget {
  const ExampleOne({super.key});

  @override
  State<ExampleOne> createState() => _ExampleOneState();
}

class _ExampleOneState extends State<ExampleOne> {
  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
          title: Center(child: Text('Provider'))),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer<ExampleOneProvider>(builder: (context,value,child){
            return  Slider(
              min: 0,
              max: 1,
              value: value.value,
              onChanged: (val) {
                value.setState(val);
              },
            );
          }),
          Consumer<ExampleOneProvider>(builder: (context,value,child){
            return   Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    child: Center(child: Text('Container 1')),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(value.value),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    child: Center(child: Text('Container 1')),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(value.value),
                    ),
                  ),
                ),
              ],
            );
          }),


        ],
      ),
    );
  }
}
