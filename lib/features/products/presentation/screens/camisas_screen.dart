import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa5.dart';

class CamisaScreen extends StatelessWidget {
  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/products/men');
          },
        ),
        title: Text('Camisas'),
      ),
      body: Center(
        child: StreamBuilder(
          stream: _databaseReference.child('Camisas').onValue,
          builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            } else if (snapshot.hasData &&
                snapshot.data!.snapshot.value != null) {
              Map<dynamic, dynamic> camisasMap =
                  snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
              List<Map<dynamic, dynamic>> camisasList =
                  camisasMap.values.toList().cast<Map<dynamic, dynamic>>();

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Dos columnas
                  crossAxisSpacing: 10, // Espacio entre columnas
                  mainAxisSpacing: 10, // Espacio entre filas
                ),
                itemCount: camisasList.length,
                itemBuilder: (context, index) {
                  var camisa = camisasList[index];
                  return GestureDetector(
                    onTap: () {
                      // Determinar a qué detalle navegar basado en algún criterio
                      String camisaId = camisa['camisaId'] ?? '';
                      String imagenUrl = camisa['imagen'] ?? '';
                      String nombre = camisa['nombre'] ?? '';
                      String Precio = camisa['Precio'] ?? '';

                      if (index % 7 == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      } else if (index % 7 == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa1(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      } else if (index % 7 == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa2(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      } else if (index % 7 == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa3(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      } else if (index % 7 == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa4(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      } else if (index % 7 == 5) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleCamisa5(
                              camisaId: camisaId,
                              imagenUrl: imagenUrl,
                              nombre: nombre,
                              Precio: Precio,
                            ),
                          ),
                        );
                      }
                    },
                    child: Card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            height: 250, // Alto deseado
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(camisa['imagen'] ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 8), // Espacio entre la imagen y el texto
                          Text(
                            camisa['nombre'] ?? 'Nombre no disponible',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\Q.${camisa['Precio'] ?? ''}',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else {
              return Text('No data available');
            }
          },
        ),
      ),
    );
  }
}
