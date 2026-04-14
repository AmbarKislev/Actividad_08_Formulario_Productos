import 'package:flutter/material.dart';
import 'guardardatosdiccionario.dart';

class CapturaProductos extends StatefulWidget {
  const CapturaProductos({super.key});

  @override
  State<CapturaProductos> createState() => _CapturaProductosState();
}

class _CapturaProductosState extends State<CapturaProductos> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _precioController = TextEditingController();
  
  String _categoriaSeleccionada = 'Panadería francesa';
  final List<String> _categorias = [
    'Panadería francesa',
    'Panadería mexicana',
    'Panadería artesanal',
    'Bebidas',
  ];

  void _guardarFormulario() {
    if (_formKey.currentState!.validate()) {
      final nombre = _nombreController.text;
      final precio = double.parse(_precioController.text);
      
      // Llamada al agente para guardar
      GestorDiccionario.guardarProducto(nombre, _categoriaSeleccionada, precio);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('¡Producto guardado exitosamente!'),
          backgroundColor: Colors.green,
        ),
      );

      // Limpiar formulario y reiniciar categoría
      _nombreController.clear();
      _precioController.clear();
      setState(() {
        _categoriaSeleccionada = 'Panadería francesa';
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Capturar Producto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Datos del Nuevo Producto',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre del Producto',
                  prefixIcon: const Icon(Icons.local_cafe),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa un nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                decoration: InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: _categorias.map((String categoria) {
                  return DropdownMenuItem<String>(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (String? nuevaCategoria) {
                  setState(() {
                    if (nuevaCategoria != null) {
                      _categoriaSeleccionada = nuevaCategoria;
                    }
                  });
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _precioController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Precio',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa un precio';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Ingresa un número válido';
                  }
                  if (double.parse(value) <= 0) {
                    return 'El precio debe ser mayor a cero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _guardarFormulario,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Guardar Producto', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
