import 'package:flutter/material.dart';

class Ejercicio1 extends StatefulWidget {
  @override
  Ejercicio1State createState() => Ejercicio1State();
}

class Ejercicio1State extends State<Ejercicio1> {
  final TextEditingController masaController = TextEditingController();
  final TextEditingController velocidadController = TextEditingController();
  double? resultado;

  void calcularEnergia() {
    final masa = double.tryParse(masaController.text);
    final velocidad = double.tryParse(velocidadController.text);

    if (masa == null || velocidad == null) return;

    if (velocidad == 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          content: Text("El objeto está en reposo (energía = 0)."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cerrar"),
            )
          ],
        ),
      );
      return;
    }

    setState(() {
      resultado = 0.5 * masa * velocidad * velocidad;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( 
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Image.asset('assets/images/paisaje.png', height: 120),
          SizedBox(height: 20),
          TextField(
            controller: masaController,
            decoration: InputDecoration(
              labelText: "Masa (kg)",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20),
          TextField(
            controller: velocidadController,
            decoration: InputDecoration(
              labelText: "Velocidad (m/s)",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: calcularEnergia,
            child: Text("Calcular"),
          ),
          if (resultado != null)
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Energía Cinética: $resultado J",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}
