import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short5.dart';

class ShortScreen extends StatelessWidget {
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
        title: Text('Short'),
      ),
      body: Center(
        child: StreamBuilder(
          stream: _databaseReference.child('Shorts').onValue,
          builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            } else if (snapshot.hasData &&
                snapshot.data!.snapshot.value != null) {
              Map<dynamic, dynamic> shortsMap =
                  snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
              List<Map<dynamic, dynamic>> ShortList =
                  shortsMap.values.toList().cast<Map<dynamic, dynamic>>();

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Dos columnas
                  crossAxisSpacing: 10, // Espacio entre columnas
                  mainAxisSpacing: 10, // Espacio entre filas
                ),
                itemCount: ShortList.length,
                itemBuilder: (context, index) {
                  var short = ShortList[index];
                  return GestureDetector(
                    onTap: () {
                      // Determinar a qué detalle navegar basado en algún criterio
                      String shortId = short['ShortId'] ?? '';
                      String imagenUrl = short['imagen'] ?? '';

                      if (index % 7 == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 1',
                              Precio: '250',
                            ),
                          ),
                        );
                      } else if (index % 7 == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort1(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 2',
                              Precio: '125',
                            ),
                          ),
                        );
                      } else if (index % 7 == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort2(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 3',
                              Precio: '275',
                            ),
                          ),
                        );
                      } else if (index % 7 == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort3(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 4',
                              Precio: '300',
                            ),
                          ),
                        );
                      } else if (index % 7 == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort4(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 5',
                              Precio: '145',
                            ),
                          ),
                        );
                      } else if (index % 7 == 5) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleShort5(
                              shortId: shortId,
                              imagenUrl: imagenUrl,
                              nombre: 'Short 6',
                              Precio: '280',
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
                                image: NetworkImage(short['imagen'] ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 8), // Espacio entre la imagen y el texto
                          Text(
                            short['nombre'] ?? 'Nombre no disponible',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\Q.${short['Precio'] ?? ''}',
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
