# 🛒 Taller 1 – Catálogo de Productos (Dart + Gitflow)

## 📝 Descripción del Proyecto
Aplicación **CRUD de consola** escrita en Dart para gestionar el catálogo de productos de una tienda. Permite **crear, listar, actualizar y eliminar** productos desde un menú interactivo.

Cada producto se guarda como un **mapa** (`Map<String, dynamic>`) con `nombre`, `precio` y `cantidad`, y todos los productos viven en una **lista** (`List<Map<String, dynamic>>`).

## 🎯 Objetivos
- Practicar **listas, mapas, ciclos y `switch-case`** en Dart.
- Validar las entradas del usuario: campos vacíos, valores no numéricos y números fuera de rango.
- Trabajar el repositorio con **Gitflow**: ramas `main`, `develop`, `feature/*` y `release/*`, con Pull Requests y commits por módulo.

## ⚙️ Funcionalidades
| Opción | Qué hace |
| :--- | :--- |
| 1. Agregar producto | Pide nombre, precio y cantidad disponible. |
| 2. Listar productos | Muestra índice, nombre, precio y cantidad en una tabla. |
| 3. Actualizar producto | Pide el número del producto y deja cambiar nombre, precio o cantidad. **Con Enter se conserva el dato anterior**, así se puede cambiar un solo dato. |
| 4. Eliminar producto | Pide el número del producto y lo quita de la lista. |
| 5. Salir | Termina el programa. |

## 📁 Estructura
```
taller1_dart_gitflow/
├── bin/
│   └── main.dart                    # Menú principal (ciclo while + switch-case)
├── lib/
│   ├── productos/
│   │   ├── agregar_producto.dart
│   │   ├── listar_productos.dart
│   │   ├── actualizar_producto.dart
│   │   └── eliminar_producto.dart
│   └── utils/
│       └── entrada.dart             # Lectura y validación de datos
├── pubspec.yaml
└── README.md
```

## 🚀 Cómo ejecutar
Requisito: [Dart SDK](https://dart.dev/get-dart) 3.5 o superior.

```bash
git clone https://github.com/progradorpro/taller1-dart-gitflow.git
cd taller1-dart-gitflow
dart pub get
dart run bin/main.dart
```

## 🌿 Gitflow
| Rama | Propósito |
| :--- | :--- |
| `main` | Código estable, etiquetado como `v1.0.0`. |
| `develop` | Integración de las funcionalidades. |
| `feature/menu-base` | Menú principal y utilidades de entrada. |
| `feature/agregar-listar` | Módulos de agregar y listar productos. |
| `feature/actualizar` | Módulo de actualizar producto. |
| `feature/eliminar` | Módulo de eliminar producto. |
| `release/v1.0.0` | Pruebas finales antes de pasar a `main`. |

Los commits siguen [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/) (`feat:`, `docs:`, `chore:`).

## 👥 Equipo de Desarrollo
| Aprendiz | Rol | Actividades asignadas |
| :--- | :--- | :--- |
| **Jose Fernando Morales** ([@progradorpro](https://github.com/progradorpro)) | Líder del repositorio y desarrollador | Configuración del repositorio y de Gitflow, menú principal, módulos de agregar, listar, actualizar y eliminar, validaciones, Pull Requests, release y documentación. |

Programa: Análisis y Desarrollo de Software (ADSO) – SENA, Ficha 3312824.
