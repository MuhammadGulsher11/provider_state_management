import 'package:flutter/material.dart';

class NotifyListenersScreen extends StatelessWidget {
  const NotifyListenersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> _counter=ValueNotifier<int>(0);
    ValueNotifier<bool> toggle=ValueNotifier<bool>(false);
    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: Text('Stateless as Stateful')),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: toggle,
              builder: (context,value,child){
                return  TextFormField(
                  obscureText: toggle.value,
                  decoration:InputDecoration(
                    hintText: 'Password',
                    suffix: InkWell(
                        onTap: (){
                          toggle.value=!toggle.value;
                        },
                        child: Icon(toggle.value ? Icons.visibility_off:Icons.visibility)),
                  ),
                );

              },
          ),

          Center(child: ValueListenableBuilder(
              valueListenable: _counter,
              builder: (context,value,child){
                return Text(_counter.value.toString(),style: TextStyle(fontSize: 50),);
              })),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
          onPressed: (){
        _counter.value++;
        print(_counter.value);
      }),
    );
  }
}
