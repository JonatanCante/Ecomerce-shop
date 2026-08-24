import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class CategoryScreen4 extends StatelessWidget {
  final String product;
  const CategoryScreen4({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Niña'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                CategoryItem(title: 'Camisas'),
                CategoryItem(title: 'Pantalones'),
                CategoryItem(title: 'Shorts'),
                CategoryItem(title: 'Vestidos'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                bottom: 105), // Ajuste el valor según sea necesario
            child: Center(
              child: Image.network(
                'https://static.vecteezy.com/system/resources/previews/018/240/894/non_2x/pretty-smiling-little-girls-with-shopping-bags-photo.jpg',
                width: 590,
                height: 280,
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
