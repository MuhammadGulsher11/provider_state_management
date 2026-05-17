import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/provider/favourite_provider.dart';
import 'package:provider_state_management/screens/favourite_saved_screen.dart';

class FovouriteScreen extends StatefulWidget {
  const FovouriteScreen({super.key});

  @override
  State<FovouriteScreen> createState() => _FovouriteScreenState();
}

class _FovouriteScreenState extends State<FovouriteScreen> {
  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: Text('Favourite App',style: TextStyle(color: Colors.white),)),
        actions: [
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>FavouriteSavedScreen()));
            },
              child: Icon(Icons.favorite)),
          SizedBox(width: 20,),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount: 100,
                itemBuilder: (context,index){
              return Consumer<FavouriteProvider>(builder: (context,value,child){
                return ListTile(
                  onTap: (){

                    if(value.selectedItem.contains(index)){
                      value.removeItem(index);
                    }
                    else{
                      value.addItem(index);
                    }
                  },
                  title: Text('Item '+index.toString()),

                  trailing: value.selectedItem.contains(index)?Icon(Icons.favorite):Icon(Icons.favorite_border_outlined),
                );
              });
            }),
          )

        ],
      ),

    );
  }
}
