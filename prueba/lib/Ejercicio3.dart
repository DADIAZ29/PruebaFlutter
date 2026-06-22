import 'package:flutter/material.dart';

class Ejercicio3 extends StatelessWidget {
  final List<Map<String, dynamic>> platillos = [
    {
      "nombre": "Ceviche de Camarón",
      "precio": 8.50,
      "region": "Costa",
      "imagen": "https://raw.githubusercontent.com/jritsqmet/web-api/refs/heads/main/assets/images/api-menu2/ceviche-camaron.jpg"
    },
    {
      "nombre": "Locro de Papa",
      "precio": 6.00,
      "region": "Sierra",
      "imagen": "https://raw.githubusercontent.com/jritsqmet/web-api/refs/heads/main/assets/images/api-menu2/locro-de-papas.jpg"
    },
    {
      "nombre": "Maito de Pescado",
      "precio": 12.00,
      "region": "Amazonia",
      "imagen": "https://raw.githubusercontent.com/jritsqmet/web-api/refs/heads/main/assets/images/api-menu2/maito-de-pescado.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: platillos.length,
      itemBuilder: (context, index) {
        final plato = platillos[index];
        return Card(
          margin: EdgeInsets.all(12),
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(plato["imagen"], height: 180, fit: BoxFit.cover),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  plato["nombre"],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text("Precio: \$${plato["precio"].toStringAsFixed(2)}"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text("Región: ${plato["region"]}"),
              ),
            ],
          ),
        );
      },
    );
  }
}
