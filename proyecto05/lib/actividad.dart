
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPromedio(),
    );
  }
}

class PantallaPromedio extends StatefulWidget {
  const PantallaPromedio({super.key});

  @override
  State<PantallaPromedio> createState() => _PantallaPromedioState();
}

class _PantallaPromedioState extends State<PantallaPromedio> {
  final TextEditingController txtNota1 = TextEditingController();
  final TextEditingController txtNota2 = TextEditingController();
  final TextEditingController txtNota3 = TextEditingController();

  double promedio = 0;
  bool calculado = false;

  void calcularPromedio() {
    double? nota1 = double.tryParse(txtNota1.text);
    double? nota2 = double.tryParse(txtNota2.text);
    double? nota3 = double.tryParse(txtNota3.text);

    if (nota1 == null ||
        nota2 == null ||
        nota3 == null ||
        nota1 < 0 ||
        nota1 > 20 ||
        nota2 < 0 ||
        nota2 > 20 ||
        nota3 < 0 ||
        nota3 > 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese tres notas válidas entre 0 y 20'),
        ),
      );
      return;
    }

    setState(() {
      promedio = (nota1 + nota2 + nota3) / 3;
      calculado = true;
    });
  }

  @override
  void dispose() {
    txtNota1.dispose();
    txtNota2.dispose();
    txtNota3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PROMEDIO DE 3 NOTAS'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.school,
              size: 70,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: txtNota1,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Ingrese la primera nota',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_one),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: txtNota2,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Ingrese la segunda nota',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_two),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: txtNota3,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Ingrese la tercera nota',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_3),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: calcularPromedio,
                child: const Text(
                  'CALCULAR PROMEDIO',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (calculado) ...[
              Text(
                'Promedio: ${promedio.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                promedio >= 11 ? '¡APROBADO!' : 'DESAPROBADO',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: promedio >= 11 ? Colors.green : Colors.red,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
