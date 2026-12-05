import '../utils/entrada.dart';

/// Opción 1: agrega un producto (un Map) a la lista del catálogo.
void agregarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Agregar producto ---');
  final nombre = leerTexto('Nombre del producto: ');
  final precio = leerPrecio('Precio: ');
  final cantidad = leerCantidad('Cantidad disponible: ');

  productos.add({
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });
  print('✔ Producto "$nombre" agregado.');
}
