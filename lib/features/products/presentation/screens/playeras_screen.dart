import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras4.dart';

class Playerascreen extends StatelessWidget {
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
        title: Text('T-Shirt'),
      ),
      body: Center(
        child: StreamBuilder(
          stream: _databaseReference.child('Playeras').onValue,
          builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            } else if (snapshot.hasData &&
                snapshot.data!.snapshot.value != null) {
              Map<dynamic, dynamic> playerasMap =
                  snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
              List<Map<dynamic, dynamic>> PlayeraList =
                  playerasMap.values.toList().cast<Map<dynamic, dynamic>>();

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Dos columnas
                  crossAxisSpacing: 10, // Espacio entre columnas
                  mainAxisSpacing: 10, // Espacio entre filas
                ),
                itemCount: PlayeraList.length,
                itemBuilder: (context, index) {
                  var playera = PlayeraList[index];
                  return GestureDetector(
                    onTap: () {
                      // Determinar a qué detalle navegar basado en algún criterio
                      String playeraId = playera['playeraId'] ?? '';
                      String imagenUrl = playera['imagen'] ?? '';

                      if (index % 7 == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePlayera(
                              playeraId: playeraId,
                              imagenUrl: imagenUrl,
                              nombre: 'T-Shirt 1',
                              Precio: '120',
                            ),
                          ),
                        );
                      } else if (index % 7 == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePlayera1(
                              playeraId: playeraId,
                              imagenUrl: imagenUrl,
                              nombre: 'T-Shirt 2',
                              Precio: '150',
                            ),
                          ),
                        );
                      } else if (index % 7 == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePlayera2(
                              playeraId: playeraId,
                              imagenUrl: imagenUrl,
                              nombre: 'T-Shirt 3',
                              Precio: '145',
                            ),
                          ),
                        );
                      } else if (index % 7 == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePlayera3(
                              playeraId: playeraId,
                              imagenUrl: imagenUrl,
                              nombre: 'T-Shirt 4',
                              Precio: '135',
                            ),
                          ),
                        );
                      } else if (index % 7 == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetallePlayera4(
                              playeraId: playeraId,
                              imagenUrl: imagenUrl,
                              nombre: 'T-Shirt 5',
                              Precio: '120',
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
                                image: NetworkImage(playera['imagen'] ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 8), // Espacio entre la imagen y el texto
                          Text(
                            playera['nombre'] ?? 'Nombre no disponible',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\Q.${playera['Precio'] ?? ''}',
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
