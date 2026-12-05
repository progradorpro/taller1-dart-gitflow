import 'dart:io';

/// Lee una línea de la consola sin espacios en los extremos.
String leerLinea(String mensaje) {
  stdout.write(mensaje);
  return stdin.readLineSync()?.trim() ?? '';
}

/// Pide un texto obligatorio (no se acepta vacío).
String leerTexto(String mensaje) {
  while (true) {
    final texto = leerLinea(mensaje);
    if (texto.isNotEmpty) return texto;
    print('⚠ Este dato es obligatorio.');
  }
}

/// Pide un número decimal mayor que 0 (para el precio).
double leerPrecio(String mensaje) {
  while (true) {
    final numero = double.tryParse(leerTexto(mensaje).replaceAll(',', '.'));
    if (numero != null && numero > 0) return numero;
    print('⚠ Precio no válido. Debe ser un número mayor que 0.');
  }
}

/// Pide un número entero mayor o igual a 0 (para la cantidad).
int leerCantidad(String mensaje) {
  while (true) {
    final numero = int.tryParse(leerTexto(mensaje));
    if (numero != null && numero >= 0) return numero;
    print('⚠ Cantidad no válida. Debe ser un entero mayor o igual a 0.');
  }
}

/// Pide el número (1..total) de un producto de la lista.
/// Devuelve el índice real (0..total-1) o null si el número no es válido.
int? leerIndiceProducto(String mensaje, int total) {
  final numero = int.tryParse(leerLinea(mensaje));
  if (numero == null || numero < 1 || numero > total) {
    print('⚠ Número fuera de rango. Debe estar entre 1 y $total.');
    return null;
  }
  return numero - 1;
}
