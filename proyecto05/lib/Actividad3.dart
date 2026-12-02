
import 'package:flutter/material.dart';

void main() {
  runApp(const ExamenPracticoApp());
}

class ExamenPracticoApp extends StatelessWidget {
  const ExamenPracticoApp({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              const CircleAvatar(
                radius: 65,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/300?img=47',
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Jhuleisy Estela Rojas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Computación e Informática - VI Ciclo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 10),

              const Icon(
                Icons.school,
                size: 42,
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      Row(
                        children: [
                          Icon(Icons.email),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Correo: jhuleisiestela@gmail.com',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.phone),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Teléfono: 902 256 628',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.location_on),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Instituto: IESTP Cutervo',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Perfil listo para editar'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Editar perfil'),
                ),
              ),

              const SizedBox(height: 12),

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
        ),
      ),
    );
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
