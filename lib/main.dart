import 'package:flutter/material.dart';
import 'package:library_app/Provider/crad_provider.dart';
import 'package:library_app/Provider/movie_provider_getalll.dart';
import 'package:library_app/Screens/home_page.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MovieProviderGetalll()),
        ChangeNotifierProvider(create: (context) => CradProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: HomePage(),
      ),
    );
  }
}
