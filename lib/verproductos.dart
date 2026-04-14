import 'package:flutter/material.dart';
import 'diccionarioproducto.dart';

class VerProductos extends StatelessWidget {
  const VerProductos({super.key});

  @override
  Widget build(BuildContext context) {
    // Convertimos los valores del mapa a una lista para ListView
    final productosList = datoproducto.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario de Productos'),
      ),
      body: productosList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    'No hay productos registrados.',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: productosList.length,
              itemBuilder: (context, index) {
                final producto = productosList[index];
                
                // Determinamos un ícono según la categoría para mejorar UX
                IconData iconoCategoria = Icons.local_cafe;
                if (producto.categoria.contains('francesa')) {
                  iconoCategoria = Icons.breakfast_dining;
                } else if (producto.categoria.contains('mexicana')) {
                  iconoCategoria = Icons.bakery_dining;
                } else if (producto.categoria.contains('artesanal')) {
                  iconoCategoria = Icons.cake;
                }

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: Colors.brown.shade100,
                      child: Icon(iconoCategoria, color: Colors.brown.shade800),
                    ),
                    title: Text(
                      producto.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('Categoría: ${producto.categoria}'),
                        Text('ID Numérico: ${producto.id}'),
                      ],
                    ),
                    trailing: Text(
                      '\$${producto.precio.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
