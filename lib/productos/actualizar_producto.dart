import '../utils/entrada.dart';
import 'listar_productos.dart';

/// Opción 3: actualiza nombre, precio o cantidad de un producto.
/// Si el usuario deja un campo vacío (Enter), se conserva el dato anterior.
void actualizarProducto(List<Map<String, dynamic>> productos) {
  if (!listarProductos(productos)) return;

  final indice = leerIndiceProducto(
    'Número del producto a actualizar: ',
    productos.length,
  );
  if (indice == null) return;

  final producto = productos[indice];
  print('Presione Enter para dejar un dato sin cambios.');

  final nombre = leerLinea('Nombre [${producto['nombre']}]: ');
  if (nombre.isNotEmpty) producto['nombre'] = nombre;

  while (true) {
    final texto = leerLinea('Precio [${producto['precio']}]: ');
    if (texto.isEmpty) break;
    final precio = double.tryParse(texto.replaceAll(',', '.'));
    if (precio != null && precio > 0) {
      producto['precio'] = precio;
      break;
    }
    print('⚠ Precio no válido. Debe ser un número mayor que 0.');
  }

  while (true) {
    final texto = leerLinea('Cantidad [${producto['cantidad']}]: ');
    if (texto.isEmpty) break;
    final cantidad = int.tryParse(texto);
    if (cantidad != null && cantidad >= 0) {
      producto['cantidad'] = cantidad;
      break;
    }
    print('⚠ Cantidad no válida. Debe ser un entero mayor o igual a 0.');
  }

  print('✔ Producto actualizado.');
}
