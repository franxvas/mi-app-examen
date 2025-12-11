import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/lista_lugares_screen.dart';
import 'screens/detalle_lugar_screen.dart';
import 'screens/formulario_lugar_screen.dart';
import 'models/lugar.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String listaLugares = '/lista-lugares';
  static const String detalleLugar = '/detalle-lugar';
  static const String formularioLugar = '/formulario-lugar';

  static Route<dynamic> generarRuta(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case listaLugares:
        return MaterialPageRoute(builder: (_) => const ListaLugaresScreen());
      case detalleLugar:
        final lugar = settings.arguments as Lugar?;
        return MaterialPageRoute(builder: (_) => DetalleLugarScreen(lugar: lugar));
      case formularioLugar:
        return MaterialPageRoute(builder: (_) => const FormularioLugarScreen());
    }

    return MaterialPageRoute(
      builder: (_) => const LoginScreen(),
    );
  }

}
