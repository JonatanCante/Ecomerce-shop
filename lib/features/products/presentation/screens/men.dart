import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CategoryScreen1 extends StatelessWidget {
  final String product;
  const CategoryScreen1({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hombre'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                CategoryItem(title: 'Camisas', route: '/camisas'),
                CategoryItem(title: 'Pantalones', route: '/pantalones'),
                CategoryItem(title: 'Shorts', route: '/shorts'),
                CategoryItem(title: 'Playeras', route: '/playeras'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                bottom: 105), // Ajuste el valor según sea necesario
            child: Center(
              child: Image.network(
                'https://thehappening.com/wp-content/uploads/2020/11/cuentas-instagram.jpg',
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
  final String route;

  const CategoryItem({Key? key, required this.title, required this.route})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      onTap: () {
        context.go(route);
      },
    );
  }
}
