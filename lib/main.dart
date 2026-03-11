import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app/provider/cart_provider.dart';
import 'package:shop_app/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shopping App',
        home: const HomePage(),
        theme: ThemeData(
          fontFamily: 'Lato',
          appBarTheme: AppBarTheme(titleTextStyle: TextStyle(fontSize: 20)),
          colorScheme: ColorScheme.dark(
            // seedColor: Colors.black,
            primary: const Color.fromARGB(255, 137, 13, 13),
            secondary: Colors.black,
          ),
          inputDecorationTheme: InputDecorationTheme(
            prefixIconColor: Color.fromRGBO(119, 119, 119, 1),
            hintStyle: TextStyle(fontWeight: FontWeight.bold),
          ),
          textTheme: TextTheme(
            titleMedium: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black,
            ),
            bodySmall: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black,
            ),
            titleLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          useMaterial3: true,
        ),
      ),
    );
  }
}
