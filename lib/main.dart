import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturaproductos.dart';
import 'verproductos.dart';

void main() => runApp(TintaYHojasApp());

class TintaYHojasApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tinta y Hojas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.brown),
      // Configuración de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => Inicio(),
        '/captura': (context) => CapturaProductos(),
        '/ver': (context) => VerProductos(),
      },
    );
  }
}