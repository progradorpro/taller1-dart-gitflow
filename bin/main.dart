import 'dart:io';

import 'package:taller1_dart_gitflow/productos/actualizar_producto.dart';
import 'package:taller1_dart_gitflow/productos/agregar_producto.dart';
import 'package:taller1_dart_gitflow/productos/eliminar_producto.dart';
import 'package:taller1_dart_gitflow/productos/listar_productos.dart';

void main() {
  // Lista de productos: cada producto es un Map con nombre, precio y cantidad.
  final List<Map<String, dynamic>> productos = [];
  var ejecutando = true;

  while (ejecutando) {
    print('\n====== CATÁLOGO DE PRODUCTOS ======');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    stdout.write('Seleccione una opción: ');

    final opcion = stdin.readLineSync()?.trim() ?? '';

    switch (opcion) {
      case '1':
        agregarProducto(productos);
        break;
      case '2':
        listarProductos(productos);
        break;
      case '3':
        actualizarProducto(productos);
        break;
      case '4':
        eliminarProducto(productos);
        break;
      case '5':
        print('¡Hasta pronto!');
        ejecutando = false;
        break;
      default:
        print('⚠ Opción no válida. Elija un número del 1 al 5.');
    }
  }
}
