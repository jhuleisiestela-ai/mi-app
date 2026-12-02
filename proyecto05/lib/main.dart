import 'package:flutter/material.dart';

void main() {
  runApp(const Aplicacion05());
}

class Aplicacion05 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PantallaPrincipal());
  }
}

class PantallaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Esta es mi pantala principal"),
            Icon(Icons.no_cell_outlined),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PantallaDescripcion(),
                  ),
                );
              },
              child: Text("Ir a la Pantalla de Descripcion"),
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaDescripcion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del Registro')),
      body: Center(
        child: Row(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Pantalla3()),
                );
              },
              child: Text("Ir a pantalla 3"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Regresar"),
            ),
          ],
        ),
      ),
    );
  }
}

class Pantalla3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pantalla 3")),
      body: Column(
        children: [
          Text("Esta la pantalla 3"),
          SizedBox(height: 20),
          Text("Aqui lleno todo lo que quiero"),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Regresar"),
          ),
        ],
      ),
    );
  }
}