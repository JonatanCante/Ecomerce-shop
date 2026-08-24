import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class CategoryScreen3 extends StatelessWidget {
  final String product;
  const CategoryScreen3({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Niño'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                const CategoryItem(title: 'Camisas'),
                const CategoryItem(title: 'Pantalones'),
                const CategoryItem(title: 'Shorts'),
                const CategoryItem(title: 'Playeras'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                bottom: 105), // Ajuste el valor según sea necesario
            child: Center(
              child: Image.network(
                'https://c8.alamy.com/compes/r0tara/retrato-de-grupo-dos-cute-adorable-ninos-preescolares-para-ir-de-compras-caucasian-nina-y-nino-corriendo-en-el-mall-los-ninos-sosteniendo-las-bolsas-de-compras-blac-r0tara.jpg',
                width: 480,
                height: 288,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Regresar'),
        icon: const Icon(Icons.reset_tv_rounded),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        onPressed: () {
          context.go('/products');
        },
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String title;

  const CategoryItem({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      onTap: () {
        // Agrega aquí la lógica para manejar la selección de la categoría
      },
    );
  }
}
