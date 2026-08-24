import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CategoryScreen2 extends StatelessWidget {
  final String product;
  const CategoryScreen2({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mujer'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                const CategoryItem(title: 'Camisas'),
                const CategoryItem(title: 'Pantalones'),
                const CategoryItem(title: 'Shorts'),
                const CategoryItem(title: 'Vestidos'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                bottom: 105), // Ajuste el valor según sea necesario
            child: Center(
              child: Image.network(
                'https://st4.depositphotos.com/5392356/22157/i/450/depositphotos_221573084-stock-photo-young-attractive-woman-buying-clothes.jpg',
                width: 500,
                height: 250,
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
