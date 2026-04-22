import 'package:flutter_application_2/screens/chat_list_screen.dart';
import 'package:flutter_application_2/screens/config_screen.dart';
import 'package:flutter_application_2/screens/start_screen.dart';
import 'package:go_router/go_router.dart';


final app_route = GoRouter(
  initialLocation:"/Start", 
  routes: [
    GoRoute(
      path: "/Start",
      builder: (context, state) => StartScreen(),
    ),


     GoRoute(
      path: "/Chatlist",
      builder: (context, state) => ChatListScreen()
      ),


      GoRoute(
      path: "/Config",
      builder: (context, state) => ConfigScreen()
      ),



  ]);