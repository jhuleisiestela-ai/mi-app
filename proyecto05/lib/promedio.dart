import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PromedioNotas(),
  ));
}

class PromedioNotas extends StatefulWidget {
  const PromedioNotas({super.key});

  @override
  State<PromedioNotas> createState() => _PromedioNotasState();
}

class _PromedioNotasState extends State<PromedioNotas> {
  final nota1 = TextEditingController();
  final nota2 = TextEditingController();
  final nota3 = TextEditingController();

  double promedio = 0.0;
  String resultado = "";

  void calcularPromedio() {
    double? n1 = double.tryParse(nota1.text);
    double? n2 = double.tryParse(nota2.text);
    double? n3 = double.tryParse(nota3.text);

    if (n1 == null || n2 == null || n3 == null ||
        n1 < 0 || n1 > 20 ||
        n2 < 0 || n2 > 20 ||
        n3 < 0 || n3 > 20) {
      setState(() {
        resultado = "Ingrese notas válidas del 0 al 20";
      });
      return;
    }

    setState(() {
      promedio = (n1 + n2 + n3) / 3;
      resultado = "Vete a la mierda";
    });
  }

  @override
  void dispose() {
    nota1.dispose();
    nota2.dispose();
    nota3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),
      appBar: AppBar(
        title: const Text("PROMEDIO DE NOTAS"),
        backgroundColor: const Color(0xFFFFF7FF),
      ),
      body: Column(
        children: [
          TextField(
            controller: nota1,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: const InputDecoration(
              hintText: "Ingrese nota 1",
            ),
          ),
          TextField(
            controller: nota2,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: const InputDecoration(
              hintText: "Ingrese nota 2",
            ),
          ),
          TextField(
            controller: nota3,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: const InputDecoration(
              hintText: "Ingrese nota 3",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: calcularPromedio,
            child: const Text("Calcular promedio"),
          ),
          const SizedBox(height: 10),
          Text(
            "El promedio es: ${promedio.toStringAsFixed(2)}",
          ),
          const SizedBox(height: 8),
          Text(
            resultado,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}