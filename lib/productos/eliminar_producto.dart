import '../utils/entrada.dart';
import 'listar_productos.dart';

/// Opción 4: elimina un producto de la lista según su número.
void eliminarProducto(List<Map<String, dynamic>> productos) {
  if (!listarProductos(productos)) return;

  final indice = leerIndiceProducto(
    'Número del producto a eliminar: ',
    productos.length,
  );
  if (indice == null) return;

  final eliminado = productos.removeAt(indice);
  print('✔ Producto "${eliminado['nombre']}" eliminado.');
}
