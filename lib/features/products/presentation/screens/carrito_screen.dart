import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teslo_shop/carrito_model.dart';

class CarritoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Bolsa'),
      ),
      body: Consumer<CarritoModel>(
        builder: (context, carrito, child) {
          if (carrito.articulosSeleccionados.isEmpty) {
            return Center(
              child: Text('Tu bolsa está vacía'),
            );
          }

          final totalPrecio = carrito.articulosSeleccionados
              .map((articulo) =>
                  double.parse(articulo['precio']) * articulo['cantidad'])
              .reduce((value, element) => value + element);

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: carrito.articulosSeleccionados.length,
                  itemBuilder: (context, index) {
                    final articulo = carrito.articulosSeleccionados[index];
                    return ListTile(
                      leading: Image.network(articulo['imagenUrl']),
                      title: Text(articulo['nombre']),
                      subtitle: Text('Talla: ${articulo['talla']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove_shopping_cart),
                            onPressed: () {
                              carrito.quitarArticulo(index);
                            },
                          ),
                          SizedBox(width: 10),
                          Text('${articulo['cantidad']}'),
                          SizedBox(width: 10),
                          Text('Q.${articulo['precioTotal']}'),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Total: Q.$totalPrecio',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        // Lógica para finalizar el pedido
                        carrito.vaciarCarrito();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Gracias por su compra')),
                        );
                      },
                      child: Text('Finalizar pedido'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
