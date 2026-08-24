import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text('Productos'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shop),
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Text(
                'Categorías',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
                leading: Image.network(
                  'https://thehappening.com/wp-content/uploads/2020/11/cuentas-instagram.jpg', // Reemplaza con la URL de tu imagen
                  width: 80, // Ancho de la imagen
                  height: 280, // Alto de la imagen
                  fit: BoxFit.cover,
                ),
                title: Text('Hombre'),
                onTap: () {
                  context.go('/products/men');
                  // Agrega aquí la navegación para productos de hombres si es necesario
                }),
            ListTile(
                leading: Image.network(
                  'https://st4.depositphotos.com/5392356/22157/i/450/depositphotos_221573084-stock-photo-young-attractive-woman-buying-clothes.jpg', // Reemplaza con la URL de tu imagen
                  width: 80, // Ancho de la imagen
                  height: 280, // Alto de la imagen
                  fit: BoxFit.cover,
                ),
                title: Text('Mujer'),
                onTap: () {
                  context.go('/products/women');
                }),
            // Agrega aquí la navegación para productos de mujeres si es necesario

            ListTile(
              leading: Image.network(
                'https://c8.alamy.com/compes/r0tara/retrato-de-grupo-dos-cute-adorable-ninos-preescolares-para-ir-de-compras-caucasian-nina-y-nino-corriendo-en-el-mall-los-ninos-sosteniendo-las-bolsas-de-compras-blac-r0tara.jpg', // Reemplaza con la URL de tu imagen
                width: 80, // Ancho de la imagen
                height: 280, // Alto de la imagen
                fit: BoxFit.cover,
              ),
              title: Text('Niño'),
              onTap: () {
                context.go('/products/boy');
                // Agrega aquí la navegación para productos de niños si es necesario
              },
            ),
            ListTile(
              leading: Image.network(
                'https://static.vecteezy.com/system/resources/previews/018/240/894/non_2x/pretty-smiling-little-girls-with-shopping-bags-photo.jpg', // Reemplaza con la URL de tu imagen
                width: 80, // Ancho de la imagen
                height: 280, // Alto de la imagen
                fit: BoxFit.cover, // Ajuste de la imagen
              ),
              title: Text('Niña'),
              onTap: () {
                context.go('/products/girl');
                // Agrega aquí la navegación para productos de niñas si es necesario
              },
            ),
          ],
        ),
      ),
      body: const _ProductsView(),
      floatingActionButton: Align(
        alignment: Alignment.bottomCenter,
        child: FloatingActionButton.extended(
          label: const Text('Cerrar Sesión'),
          icon: const Icon(Icons.exit_to_app),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white, // Color de fondo negro
          onPressed: () {
            context.go('/login');
          },
        ),
      ),
    );
  }
}

class _ProductsView extends StatelessWidget {
  const _ProductsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.network(
        'https://cocoi.ws/cdn/shop/articles/Compras-en-linea-ropa-cocoi_1000x.jpg?v=1642202323', // Reemplaza esto con la URL de tu imagen
        width: 600, // Ajusta el ancho de la imagen según sea necesario
        height: 700, // Ajusta la altura de la imagen según sea necesario
        fit: BoxFit
            .contain, // Ajusta la forma en que la imagen se ajusta al widget
      ),
    );
  }
}
