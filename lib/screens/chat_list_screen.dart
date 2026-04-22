import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/chat_model.dart';
import 'package:go_router/go_router.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});
 
 
 
 
  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class   _ChatListScreenState extends State<ChatListScreen>{
  List<Chat> chats = [
    Chat(nombre: "carlos", mensaje: "hoy hay partido?", fecha: "2023-10-10", Avatar: "avatar1"),
    Chat(nombre: "andres", mensaje: "hola?", fecha: "2023-11-10", Avatar: "avatar2"),
    Chat(nombre: "fabio", mensaje: "hola?", fecha: "2023-12-10", Avatar: "avatar3"),
    
  ];

 void verConfig(){
   context.go("/Config");

   //Navigator.pushNamed(context, "/Configuration");
 }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Whatsapp"),
         actions: [
         IconButton(onPressed: verConfig, icon: Icon(Icons.engineering)),
         IconButton(onPressed: (){},  icon: Icon(Icons.camera)),
         ],
              ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (BuildContext context, int index){
         final chat =chats[index];
          return ListTile(
            leading: CircleAvatar(
            child: Text(chat.nombre!.substring(0, 2)),
            
            ), 
            title: Text(chat.nombre.toString()),
            subtitle: Text(chat.mensaje.toString()),
            trailing: Text(chat.fecha.toString()),
            
            
            );
            
          
        }
      )
    );
  }
 }