import 'package:flutter/material.dart';

void main() {
  runApp(const AgendaPersonal());
}

class AgendaPersonal extends StatelessWidget {
  const AgendaPersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agenda Personal',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PantallaAgenda(),
    );
  }
}

// PANTALLA 1: AGENDA PERSONAL
class PantallaAgenda extends StatelessWidget {
  const PantallaAgenda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda Personal'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.person_add),
          label: const Text('Agregar Amigo'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PantallaNuevoAmigo(),
              ),
            );
          },
        ),
      ),
    );
  }
}

// PANTALLA 2: NUEVO AMIGO
class PantallaNuevoAmigo extends StatefulWidget {
  const PantallaNuevoAmigo({super.key});

  @override
  State<PantallaNuevoAmigo> createState() =>
      _PantallaNuevoAmigoState();
}

class _PantallaNuevoAmigoState
    extends State<PantallaNuevoAmigo> {

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController direccionController =
      TextEditingController();

  final TextEditingController celularController =
      TextEditingController();

  final TextEditingController fechaController =
      TextEditingController();

  @override
  void dispose() {
    nombreController.dispose();
    direccionController.dispose();
    celularController.dispose();
    fechaController.dispose();
    super.dispose();
  }

  Future<void> seleccionarFecha() async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'Seleccionar fecha de nacimiento',
    );

    if (fecha != null) {
      fechaController.text =
          '${fecha.day.toString().padLeft(2, '0')}/'
          '${fecha.month.toString().padLeft(2, '0')}/'
          '${fecha.year}';
    }
  }

  void guardarAmigo() {
    if (nombreController.text.trim().isEmpty ||
        direccionController.text.trim().isEmpty ||
        celularController.text.trim().isEmpty ||
        fechaController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Amigo ${nombreController.text} registrado correctamente',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo Amigo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // CAMPO NOMBRE
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            // CAMPO DIRECCION
            TextField(
              controller: direccionController,
              decoration: const InputDecoration(
                labelText: 'Dirección',
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),

            const SizedBox(height: 20),

            // CAMPO CELULAR
            TextField(
              controller: celularController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Celular',
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.phone_android),
              ),
            ),

            const SizedBox(height: 20),

            // FECHA DE NACIMIENTO
            TextField(
              controller: fechaController,
              readOnly: true,
              onTap: seleccionarFecha,
              decoration: const InputDecoration(
                labelText: 'Fecha de Nacimiento',
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_month),
                hintText: 'Seleccione una fecha',
              ),
            ),

            const SizedBox(height: 35),

            // BOTONES GUARDAR Y REGRESAR
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton.icon(
                  onPressed: guardarAmigo,
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar'),
                ),

                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Regresar'),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}