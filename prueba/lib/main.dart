import 'package:flutter/material.dart';
import 'ejercicio1.dart';
import 'ejercicio2.dart';
import 'ejercicio3.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    Ejercicio1(),
    Ejercicio2(),
    Ejercicio3(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Vista Principal"),
        actions: [
          IconButton(
            icon: Icon(Icons.info, color: const Color.fromARGB(255, 151, 26, 26)),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Ejercicios de Programación"),
                  content: Text(
                    "Programador: Juan Paz\nCarrera: Desarrollo de Software"
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cerrar"),
                    )
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.science),
            label: "Ej1",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.health_and_safety),
            label: "Ej2",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: "Ej3",
          ),
        ],
      ),
    );
  }
}
