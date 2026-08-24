import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teslo_shop/carrito_model.dart';
import 'package:teslo_shop/features/products/presentation/screens/carrito_screen.dart'; // Importar la nueva pantalla

class DetallePlayera1 extends StatefulWidget {
  final String imagenUrl;
  final String playeraId;
  final String nombre;
  final String Precio;

  const DetallePlayera1({
    required this.imagenUrl,
    required this.playeraId,
    required this.nombre,
    required this.Precio,
  }) : super();

  @override
  _DetallePlayeraState createState() => _DetallePlayeraState();
}

class _DetallePlayeraState extends State<DetallePlayera1> {
  int _cantidadSeleccionada = 0;

  void _actualizarInventario(BuildContext context, String talla) async {
    final carrito = Provider.of<CarritoModel>(context, listen: false);
    final itemExistenteIndex = carrito.articulosSeleccionados.indexWhere(
        (item) => item['id'] == widget.playeraId && item['talla'] == talla);

    if (itemExistenteIndex != -1) {
      // Si el artículo ya está en el carrito, aumentamos la cantidad y el precio total
      final itemExistente = carrito.articulosSeleccionados[itemExistenteIndex];
      final nuevaCantidad = itemExistente['cantidad'] + 1;
      final nuevoPrecioTotal = double.parse(widget.Precio) * nuevaCantidad;

      carrito.aumentarCantidad(
          itemExistenteIndex, nuevaCantidad, nuevoPrecioTotal);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Cantidad de talla $talla aumentada a $nuevaCantidad en la bolsa.'),
        ),
      );
    } else {
      // Si el artículo no está en el carrito, lo agregamos como un nuevo item
      DatabaseReference dbRef = FirebaseDatabase.instance
          .ref()
          .child('Playeras')
          .child('Playera1')
          .child('talla')
          .child(talla);

      try {
        // Obtener el valor actual
        DatabaseEvent event = await dbRef.once();
        if (event.snapshot.value == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No hay suficientes unidades de la talla $talla.'),
            ),
          );
          return;
        }

        // Restar 1 del inventario si hay unidades disponibles
        int cantidadActual = (event.snapshot.value as num).toInt();
        if (cantidadActual > 0) {
          await dbRef.set(cantidadActual - 1);

          carrito.agregarArticulo(widget.playeraId, talla, widget.imagenUrl,
              widget.nombre, widget.Precio);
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
        title: Text('Detalle de la T-Shirt'),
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
              widget.nombre, // Mostrar el nombre de la camisa
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Precio: Q.${widget.Precio}', // Mostrar el precio de la camisa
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
                _buildSizeButton(context, 'XS'),
                SizedBox(width: 8),
                _buildSizeButton(context, 'S'),
                SizedBox(width: 8),
                _buildSizeButton(context, 'M'),
                SizedBox(width: 8),
                _buildSizeButton(context, 'L'),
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
              label: Text('Agregar a la bolsa'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeButton(BuildContext context, String size) {
    return ElevatedButton(
      onPressed: () {
        _actualizarInventario(context, size);
      },
      child: Text(size),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
