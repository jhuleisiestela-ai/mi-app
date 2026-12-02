import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(
      appBar: AppBar(title: const Text("Ejercicio de repaso")),
      body: Column(
        children:[
          const Text("mi hombre es marita", style: TextStyle(fontSize: 24)),
          SizedBox(height: 10,),
          Image.asset('assets/images/WhatsApp Image 2026-06-30 at 10.06.45 AM.jpeg', width: 100),
          const Text("soy de pomabamba - ancash"),
           SizedBox(height: 10,),
           const Text("soy signo virgo"),
           SizedBox(height: 10,),
           Icon(Icons.people),
           SizedBox(height: 10,),
           ElevatedButton(onPressed: () {}, child: Text("Aceeptar")),

           ],
    ),
    ),
    );
  }
}