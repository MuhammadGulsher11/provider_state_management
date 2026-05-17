import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/provider/Auth_provider.dart';
import 'package:provider_state_management/provider/Theme_changer_provider.dart';
import 'package:provider_state_management/provider/count_provider.dart';
import 'package:provider_state_management/provider/example_one_provider.dart';
import 'package:provider_state_management/provider/favourite_provider.dart';
import 'package:provider_state_management/screens/dark_theme.dart';
import 'package:provider_state_management/screens/example_count.dart';
import 'package:provider_state_management/screens/example_one.dart';
import 'package:provider_state_management/screens/favourite/fovourite_screen.dart';
import 'package:provider_state_management/screens/login_screen.dart';
import 'package:provider_state_management/screens/notify_listeners_screen.dart';
import 'package:provider_state_management/stf_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print('build');
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => ExampleOneProvider()),
        ChangeNotifierProvider(create: (_) => FavouriteProvider()),
        ChangeNotifierProvider(create: (_) => ThemeChanger()),
        ChangeNotifierProvider(create: (_)=>AuthProvider()),

      ],
      child: Builder(builder: (BuildContext context){
        final themeChanger=Provider.of<ThemeChanger>(context);
        return MaterialApp(
          themeMode: themeChanger.themeMode,
          title: 'Flutter Demo',
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.red,

            appBarTheme: AppBarTheme(
              backgroundColor: Colors.red,
            ),

              primaryColor: Colors.orange,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          darkTheme: ThemeData(
            iconTheme: IconThemeData(
              color: Colors.pink,
            ),
            brightness: Brightness.dark,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.teal,
            ),
            primarySwatch: Colors.yellow,
            primaryColor: Colors.purple,

          ),
          home: LoginScreen(),
        );
      })
    );
  }
}
