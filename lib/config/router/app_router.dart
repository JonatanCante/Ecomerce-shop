import 'package:go_router/go_router.dart';
import 'package:teslo_shop/features/auth/presentation/screens/login_screen.dart';
import 'package:teslo_shop/features/auth/presentation/screens/register_screen.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_Shorts/detalle_Short5.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_pantalones/detalle_pantalon5.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screen_playeras/detalle_Playeras4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa1.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa2.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa3.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa4.dart';
import 'package:teslo_shop/features/products/presentation/compras_screenc_camisas/detalle_camisa5.dart';
import 'package:teslo_shop/features/products/presentation/screens/men.dart';
import 'package:teslo_shop/features/products/presentation/screens/boy.dart';
import 'package:teslo_shop/features/products/presentation/screens/girl.dart';
import 'package:teslo_shop/features/products/presentation/screens/pantalones_screen.dart';
import 'package:teslo_shop/features/products/presentation/screens/playeras_screen.dart';
import 'package:teslo_shop/features/products/presentation/screens/products_screen.dart';
import 'package:teslo_shop/features/products/presentation/screens/camisas_screen.dart';
import 'package:teslo_shop/features/products/presentation/screens/short_screen.dart';
import 'package:teslo_shop/features/products/presentation/screens/women.dart';

final appRouter = GoRouter(
  initialLocation: '/products',
  routes: [
    // Rutas de autenticación
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    // Ruta de lista de productos
    GoRoute(
      path: '/products',
      builder: (context, state) => const ProductsScreen(),
    ),

    // Rutas de categorías de productos
    GoRoute(
      path: '/products/men',
      builder: (context, state) => const CategoryScreen1(product: 'men'),
    ),
    GoRoute(
      path: '/products/women',
      builder: (context, state) => const CategoryScreen2(product: 'women'),
    ),

    GoRoute(
      path: '/products/boy',
      builder: (context, state) => const CategoryScreen3(product: 'bot'),
    ),

    GoRoute(
      path: '/products/girl',
      builder: (context, state) => const CategoryScreen4(product: 'girl'),
    ),

    GoRoute(
      path: '/camisas',
      builder: (context, state) => CamisaScreen(),
    ),

    GoRoute(
        path: '/DetalleCamisa',
        builder: (context, state) => const DetalleCamisa(
              imagenUrl: '',
              camisaId: '1',
              nombre: '',
              Precio: '',
            )),

    GoRoute(
      path: '/DetalleCamisa1',
      builder: (context, state) => const DetalleCamisa1(
        imagenUrl: '',
        camisaId: '2',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetalleCamisa2',
      builder: (context, state) => const DetalleCamisa2(
        imagenUrl: '',
        camisaId: '3',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetalleCamisa3',
      builder: (context, state) => const DetalleCamisa3(
        imagenUrl: '',
        camisaId: '4',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetalleCamisa4',
      builder: (context, state) => const DetalleCamisa4(
        imagenUrl: '',
        camisaId: '5',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetalleCamisa5',
      builder: (context, state) => const DetalleCamisa5(
        imagenUrl: '',
        camisaId: '6',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/Pantalones',
      builder: (context, state) => PantalonScreen(),
    ),

    GoRoute(
        path: '/DetallePantalon',
        builder: (context, state) => const DetallePantalon(
              imagenUrl: '',
              pantalonId: '1',
              nombre: '',
              Precio: '',
            )),

    GoRoute(
      path: '/DetallePantalon1',
      builder: (context, state) => const DetallePantalon1(
        imagenUrl: '',
        pantalonId: '2',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetallePantalon2',
      builder: (context, state) => const DetallePantalon2(
        imagenUrl: '',
        pantalonId: '3',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetallePantalon3',
      builder: (context, state) => const DetallePantalon3(
        imagenUrl: '',
        pantalonId: '4',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetallePantalon4',
      builder: (context, state) => const DetallePantalon4(
        imagenUrl: '',
        pantalonId: '5',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetallePantalon5',
      builder: (context, state) => const DetallePantalon5(
        imagenUrl: '',
        pantalonId: '6',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/Shorts',
      builder: (context, state) => ShortScreen(),
    ),

    GoRoute(
        path: '/DetalleShort',
        builder: (context, state) => const DetalleShort(
              imagenUrl: '',
              shortId: '1',
              nombre: '',
              Precio: '',
            )),

    GoRoute(
      path: '/DetalleShort1',
      builder: (context, state) => const DetalleShort1(
        imagenUrl: '',
        shortId: '2',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetalleShort2',
      builder: (context, state) => const DetalleShort2(
        imagenUrl: '',
        shortId: '3',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetalleShort3',
      builder: (context, state) => const DetalleShort3(
        imagenUrl: '',
        shortId: '4',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetalleShort4',
      builder: (context, state) => const DetalleShort4(
        imagenUrl: '',
        shortId: '5',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetalleShort5',
      builder: (context, state) => const DetalleShort5(
        imagenUrl: '',
        shortId: '6',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/Playeras',
      builder: (context, state) => Playerascreen(),
    ),

    GoRoute(
        path: '/DetallePlayera',
        builder: (context, state) => const DetallePlayera(
              imagenUrl: '',
              playeraId: '1',
              nombre: '',
              Precio: '',
            )),

    GoRoute(
      path: '/DetallePlayera1',
      builder: (context, state) => const DetallePlayera1(
        imagenUrl: '',
        playeraId: '2',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetallePlayera2',
      builder: (context, state) => const DetallePlayera2(
        imagenUrl: '',
        playeraId: '3',
        nombre: '',
        Precio: '',
      ),
    ),

    GoRoute(
      path: '/DetallePlayera3',
      builder: (context, state) => const DetallePlayera3(
        imagenUrl: '',
        playeraId: '4',
        nombre: '',
        Precio: '',
      ),
    ),
    GoRoute(
      path: '/DetallePlayera4',
      builder: (context, state) => const DetallePlayera4(
        imagenUrl: '',
        playeraId: '5',
        nombre: '',
        Precio: '',
      ),
    ),

    // Ruta predeterminada (página de productos)
    GoRoute(
      path: '/',
      builder: (context, state) => const ProductsScreen(),
    ),
  ],
);
