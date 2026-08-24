import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teslo_shop/carrito_model.dart';
import 'package:teslo_shop/features/products/presentation/screens/carrito_screen.dart';

class DetallePantalon4 extends StatefulWidget {
  final String imagenUrl;
  final String pantalonId;
  final String nombre;
  final String Precio;

  const DetallePantalon4({
    Key? key,
    required this.imagenUrl,
    required this.pantalonId,
    required this.nombre,
    required this.Precio,
  }) : super(key: key);

  @override
  _DetallePantalonState createState() => _DetallePantalonState();
}

class _DetallePantalonState extends State<DetallePantalon4> {
  int _cantidadSeleccionada = 0;

  void _actualizarInventario(BuildContext context, String talla) async {
    final carrito = Provider.of<CarritoModel>(context, listen: false);
    final itemExistenteIndex = carrito.articulosSeleccionados.indexWhere(
        (item) => item['id'] == widget.pantalonId && item['talla'] == talla);

    if (itemExistenteIndex != -1) {
      final itemExistente = carrito.articulosSeleccionados[itemExistenteIndex];
      final nuevaCantidad = itemExistente['cantidad'] + 1;

      final nuevoPrecioTotal = widget.Precio * nuevaCantidad;
      carrito.aumentarCantidad(
          itemExistenteIndex, nuevaCantidad, nuevoPrecioTotal as double);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Cantidad de talla $talla aumentada a $nuevaCantidad en la bolsa.'),
        ),
      );
    } else {
      DatabaseReference dbRef = FirebaseDatabase.instance
          .ref()
          .child('Pantalones')
          .child('Pantalon')
          .child('talla')
          .child(talla);

      try {
        DatabaseEvent event = await dbRef.once();
        if (event.snapshot.value == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No hay suficientes unidades de la talla $talla.'),
            ),
          );
          return;
        }

        int cantidadActual = (event.snapshot.value as num).toInt();
        if (cantidadActual > 0) {
          await dbRef.set(cantidadActual - 1);

          carrito.agregarArticulo(widget.pantalonId, talla, widget.imagenUrl,
              widget.nombre, widget.Precio.toString());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Talla $talla agregada a la bolsa. Quedan ${cantidadActual - 1} unidades.',
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No hay suficientes unidades de la talla $talla.'),
            ),
          );
        }
      } catch (e) {
        debugPrint('Error al actualizar el inventario: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al actualizar el inventario.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle del Pantalón'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.shopping_cart),
              Consumer<CarritoModel>(
                builder: (context, carrito, _) {
                  final cantidadSeleccionada =
                      carrito.articulosSeleccionados.length;
                  return Visibility(
                    visible: cantidadSeleccionada > 0,
                    child: Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '$cantidadSeleccionada',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Image.network(
                widget.imagenUrl,
                errorBuilder: (context, error, stackTrace) {
                  return Text('No se pudo cargar la imagen');
                },
              ),
            ),
            SizedBox(height: 10),
            Text(
              widget.nombre,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Precio: Q.${widget.Precio}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              'Seleccione su talla:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSizeButton(context, '28'),
                SizedBox(width: 8),
                _buildSizeButton(context, '30'),
                SizedBox(width: 8),
                _buildSizeButton(context, '32'),
                SizedBox(width: 8),
                _buildSizeButton(context, '34'),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CarritoScreen()),
                );
              },
              icon: Icon(Icons.shopping_cart),
              label: Text('Ir a la bolsa'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 12.0),
                textStyle: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeButton(BuildContext context, String talla) {
    return ElevatedButton(
      onPressed: () => _actualizarInventario(context, talla),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        textStyle: TextStyle(fontSize: 16),
      ),
      child: Text(talla),
    );
  }
}
