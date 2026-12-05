/// Opción 2: muestra todos los productos con índice, nombre, precio y cantidad.
/// Devuelve false si no hay productos, para que otras opciones lo sepan.
bool listarProductos(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos registrados.');
    return false;
  }

  print('\n${'#'.padRight(4)}${'Nombre'.padRight(22)}'
      '${'Precio'.padLeft(12)}${'Cantidad'.padLeft(10)}');
  print('-' * 48);
  for (var i = 0; i < productos.length; i++) {
    final producto = productos[i];
    final precio = (producto['precio'] as double).toStringAsFixed(2);
    print('${'${i + 1}'.padRight(4)}'
        '${(producto['nombre'] as String).padRight(22)}'
        '${'\$$precio'.padLeft(12)}'
        '${'${producto['cantidad']}'.padLeft(10)}');
  }
  return true;
}
