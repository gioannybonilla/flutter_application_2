import 'package:flutter_application_2/domain/app_router.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(App());

}

  class App extends StatelessWidget {
   const App({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: app_route,
        
        
        
      );
    }
  }
