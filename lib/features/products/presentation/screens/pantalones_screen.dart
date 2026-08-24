import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon5.dart';

class PantalonScreen extends StatelessWidget {
  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.push('/products/men');
          },
        ),
        title: Text('Jeans'),
      ),
      body: Center(
        child: StreamBuilder(
          stream: _databaseReference.child('Pantalones').onValue,
          builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            } else if (snapshot.hasData &&
                snapshot.data!.snapshot.value != null) {
              Map<dynamic, dynamic> pantalonesMap =
                  snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
              List<Map<dynamic, dynamic>> pantalonList =
                  pantalonesMap.values.toList().cast<Map<dynamic, dynamic>>();

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Dos columnas
                  crossAxisSpacing: 10, // Espacio entre columnas
                  mainAxisSpacing: 10, // Espacio entre filas
                ),
                itemCount: pantalonList.length,
                itemBuilder: (context, index) {
                  var pantalon = pantalonList[index];
                  return GestureDetector(
                    onTap: () {
                      // Determinar a qué detalle navegar basado en algún criterio
                      String pantalonId = pantalon['pantalonId'] ?? '';
                      String imagenUrl = pantalon['imagen'] ?? '';

                      if (index % 7 == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 1',
                              Precio: '450',
                            ),
                          ),
                        );
                      } else if (index % 7 == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon1(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 2',
                              Precio: '480',
                            ),
                          ),
                        );
                      } else if (index % 7 == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon2(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 3',
                              Precio: '200',
                            ),
                          ),
                        );
                      } else if (index % 7 == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon3(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 4',
                              Precio: '125',
                            ),
                          ),
                        );
                      } else if (index % 7 == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon4(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 5',
                              Precio: '625',
                            ),
                          ),
                        );
                      } else if (index % 7 == 5) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePantalon5(
                              pantalonId: pantalonId,
                              imagenUrl: imagenUrl,
                              nombre: 'Pantalon 6',
                              Precio: '415',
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
                                image: NetworkImage(pantalon['imagen'] ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 8), // Espacio entre la imagen y el texto
                          Text(
                            pantalon['nombre'] ?? 'Nombre no disponible',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\Q.${pantalon['Precio'] ?? ''}',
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
