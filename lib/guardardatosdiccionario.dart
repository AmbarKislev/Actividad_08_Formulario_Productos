import 'diccionarioproducto.dart';
import 'claseproducto.dart';

class GestorDiccionario {
  // Manejaremos el autonumérico internamente
  static int _siguienteId = 1;

  static void guardarProducto(String nombre, String categoria, double precio) {
    int id = _siguienteId++;
    
    Producto nuevoProducto = Producto(
      id: id,
      nombre: nombre,
      categoria: categoria,
      precio: precio,
    );
    
    // Lo guardamos en el diccionario global
    datoproducto[id] = nuevoProducto;
  }
}
