import'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StartScreen extends StatefulWidget{
  const StartScreen({super.key});
 
 
  @override
  State<StartScreen> createState() => _StartScreenState();
} 
class _StartScreenState extends State<StartScreen>{
  final codigo = TextEditingController();
  String secret = "123456";
  int contador = 0;


  void verificar(){
    if(codigo.text == secret){
      context.go("/chatlist");
    }
    else{
      setState(() {
        contador++;
      });      
    }
  }
  @override
  Widget build(BuildContext context) {

   return Scaffold(
       body: Center(
        child: 
          Column(
            children: [
              TextField(
                controller : codigo,),
               
              ElevatedButton(
                onPressed:verificar,
                child: Text("verificar")),
                const Text("Has fallado esta cantidad de veces "),
                Text(contador.toString())
              
              ],
              
              
              
            

   ),
   
   ),


  );
  }
  
}


      
