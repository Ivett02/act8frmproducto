import 'claseproducto.dart';
import 'diccionarioproducto.dart';

class GuardarDatosAgente {
  static void registrarProducto(String nombre, String categoria, double precio) {
    // Generar ID autonumérico basado en el tamaño actual del diccionario
    int nuevoId = datosProducto.length + 1;
    
    Producto nuevo = Producto(
      id: nuevoId,
      nombre: nombre,
      categoria: categoria,
      precio: precio,
    );

    // Guardar en el diccionario
    datosProducto[nuevoId] = nuevo;
  }
}