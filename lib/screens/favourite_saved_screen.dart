import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/favourite_provider.dart';
class FavouriteSavedScreen extends StatefulWidget {
  const FavouriteSavedScreen({super.key});

  @override
  State<FavouriteSavedScreen> createState() => _FavouriteSavedScreenState();
}

class _FavouriteSavedScreenState extends State<FavouriteSavedScreen> {
  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<FavouriteProvider>(context);
    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: Text('Your Favourites::::',style: TextStyle(color: Colors.white),)),
        actions: [
          Icon(Icons.favorite),
          SizedBox(width: 20,),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount: provider.selectedItem.length,
                itemBuilder: (context,index){
                  return Consumer<FavouriteProvider>(builder: (context,value,child){
                    return ListTile(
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
