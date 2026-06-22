import 'package:flutter/material.dart';

class Ejercicio2 extends StatefulWidget {
  @override
  Ejercicio2State createState() => Ejercicio2State();
}

class Ejercicio2State extends State<Ejercicio2> {
  final TextEditingController sistolicaController = TextEditingController();
  final TextEditingController diastolicaController = TextEditingController();
  double? resultado;

  void calcularPAM() {
    final sistolica = double.tryParse(sistolicaController.text);
    final diastolica = double.tryParse(diastolicaController.text);

    if (sistolica == null || diastolica == null) return;

    if (sistolica < diastolica) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Error"),
          content: Text("Valores inválidos: la sistólica no puede ser menor que la diastólica."),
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
      resultado = diastolica + (sistolica - diastolica) / 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: sistolicaController,
            decoration: InputDecoration(
              labelText: "Presión Sistólica (mmHg)",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20),
          TextField(
            controller: diastolicaController,
            decoration: InputDecoration(
              labelText: "Presión Diastólica (mmHg)",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: calcularPAM,
            child: Text("Calcular PAM"),
          ),
          if (resultado != null)
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "PAM: ${resultado!.toStringAsFixed(2)} mmHg",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}
