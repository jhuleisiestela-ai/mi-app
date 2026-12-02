import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const new ({super.key});

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar: AppBar(title: const Text("Jhuleisy Estela Rojas")),
        body: Column(
          children: [
            const Text("Tarjeta de perfil", style: TextStyle(fontSize: 22, color:Color.fromARGB(255, 7, 131, 169))),
            SizedBox(height:20),
             const Text("cutervo",style: TextStyle(fontSize: 22, color:Color.fromARGB(255, 255, 64, 64))),
              SizedBox(height:20),
              const Text("20 años de edad ",style: TextStyle(fontSize: 22, color:Color.fromARGB(255, 121, 160, 214))),
              SizedBox(height:20),
                const Text("Computacion e informatica" ,style: TextStyle(fontSize: 22, color:Color.fromARGB(255, 200, 142, 142))),
              SizedBox(height:20),
                const Text("VI ciclo",style: TextStyle(fontSize: 22, color:Color.fromARGB(255, 0, 52, 55))),
              SizedBox(height:20),
              Icon(Icons.email_outlined),
              Icon(Icons.location_city),
              Icon(Icons.school),
               SizedBox(height:10),
               ElevatedButton(onPressed:() {}, child: Text("Editar perfil")),
               const SizedBox(height: 12),

              const SizedBox(height: 12),
               ),
              ),


              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ListaProductos(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text('Ver productos'),
              ),
              ),
            ],
          ),

  }
}

class ListaProductos extends StatelessWidget {
  const ListaProductos({super.key});

  final List<Map<String, dynamic>> productos = const [
    {'nombre': 'Laptop Lenovo', 'precio': 2500.00, 'icono': Icons.laptop},
    {'nombre': 'Mouse inalámbrico', 'precio': 80.00, 'icono': Icons.mouse},
    {'nombre': 'Teclado mecánico', 'precio': 150.00, 'icono': Icons.keyboard},
    {'nombre': 'Monitor 24 pulgadas', 'precio': 650.00, 'icono': Icons.desktop_windows},
    {'nombre': 'Audífonos', 'precio': 120.00, 'icono': Icons.headphones},
    {'nombre': 'Memoria USB 64 GB', 'precio': 45.00, 'icono': Icons.usb},
  ];

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Productos'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (ancho < 600) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                return _productoCard(productos[index]);
              },
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 2.3,
            ),
            itemCount: productos.length,
            itemBuilder: (context, index) {
              return _productoCard(productos[index]);
            },
          );
        },
      ),
    );
  }

  Widget _productoCard(Map<String, dynamic> producto) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          child: Icon(producto['icono'] as IconData),
        ),
        title: Text(
          producto['nombre'] as String,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          'S/ ${(producto['precio'] as double).toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
