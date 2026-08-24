import 'package:flutter/foundation.dart';
import 'package:firebase_database/firebase_database.dart';

class CarritoModel with ChangeNotifier {
  final DatabaseReference _carritoRef =
      FirebaseDatabase.instance.ref().child('Carrito');
  List<Map<String, dynamic>> _articulosSeleccionados = [];

  List<Map<String, dynamic>> get articulosSeleccionados =>
      _articulosSeleccionados;

  void agregarArticulo(String id, String talla, String imagenUrl, String nombre,
      String precio) async {
    String itemKey = '${id}_$talla';

    // Verificar si el artículo ya existe en la lista
    int indexExistente = _articulosSeleccionados.indexWhere(
        (articulo) => articulo['id'] == id && articulo['talla'] == talla);

    if (indexExistente != -1) {
      // Si el artículo ya existe, actualizar la cantidad y el precio total
      _articulosSeleccionados[indexExistente]['cantidad']++;
      _articulosSeleccionados[indexExistente]['precioTotal'] =
          (double.parse(precio.replaceAll(',', '.')) *
                  _articulosSeleccionados[indexExistente]['cantidad'])
              .toStringAsFixed(2);

      // Actualizar en la base de datos
      await _carritoRef.child(itemKey).update({
        'cantidad': _articulosSeleccionados[indexExistente]['cantidad'],
        'precioTotal': _articulosSeleccionados[indexExistente]['precioTotal'],
      });
    } else {
      // Si el artículo no existe, agregarlo a la lista y a la base de datos
      final articulo = {
        'id': id,
        'talla': talla,
        'imagenUrl': imagenUrl,
        'nombre': nombre,
        'precio': precio,
        'cantidad': 1,
        'precioTotal': precio
      };
      _articulosSeleccionados.add(articulo);

      // Guardar en la base de datos
      await _carritoRef.child(itemKey).set(articulo);
    }

    notifyListeners(); // Notificar a los escuchadores del cambio
  }

  void quitarArticulo(int index) {
    final id = _articulosSeleccionados[index]['id'];
    final talla = _articulosSeleccionados[index]['talla'];
    String itemKey = '${id}_$talla';

    _carritoRef.child(itemKey).remove(); // Eliminar de la base de datos
    _articulosSeleccionados.removeAt(index);
    notifyListeners();
  }

  void vaciarCarrito() {
    _articulosSeleccionados.clear();
    notifyListeners();
    _carritoRef.remove(); // Eliminar el nodo Carrito en la base de datos
  }

  void aumentarCantidad(int index, int nuevaCantidad, double nuevoPrecioTotal) {
    _articulosSeleccionados[index]['cantidad']++;
    _articulosSeleccionados[index]['precioTotal'] = (double.parse(
                _articulosSeleccionados[index]['precio'].replaceAll(',', '.')) *
            _articulosSeleccionados[index]['cantidad'])
        .toStringAsFixed(2);
    String itemKey =
        '${_articulosSeleccionados[index]['id']}_${_articulosSeleccionados[index]['talla']}';
    _carritoRef.child(itemKey).update({
      'cantidad': _articulosSeleccionados[index]['cantidad'],
      'precioTotal': _articulosSeleccionados[index]['precioTotal'],
    }); // Actualizar en la base de datos
    notifyListeners();
  }

  void disminuirCantidad(int index) {
    if (_articulosSeleccionados[index]['cantidad'] > 1) {
      _articulosSeleccionados[index]['cantidad']--;
      _articulosSeleccionados[index]['precioTotal'] = (double.parse(
                  _articulosSeleccionados[index]['precio']
                      .replaceAll(',', '.')) *
              _articulosSeleccionados[index]['cantidad'])
          .toStringAsFixed(2);
      String itemKey =
          '${_articulosSeleccionados[index]['id']}_${_articulosSeleccionados[index]['talla']}';
      _carritoRef.child(itemKey).update({
        'cantidad': _articulosSeleccionados[index]['cantidad'],
        'precioTotal': _articulosSeleccionados[index]['precioTotal'],
      }); // Actualizar en la base de datos
    } else {
      quitarArticulo(index); // Eliminar si la cantidad es 1
    }
    notifyListeners();
  }
}
