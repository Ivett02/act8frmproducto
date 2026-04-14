import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC), // Fondo crema
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Corregido: Color(0xFF + Código Hexadecimal)
            const Icon(
              Icons.menu_book, 
              size: 80, 
              color: Color(0xFF722F37), // Color vino
            ),
            const SizedBox(height: 20),
            const Text(
              "Tinta y Hojas",
              style: TextStyle(
                fontSize: 32, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFF722F37), // Color vino
              ),
            ),
            const SizedBox(height: 40),
            _botonMenu(context, "Registrar Producto", Icons.add_circle_outline, '/captura'),
            const SizedBox(height: 20),
            _botonMenu(context, "Ver Inventario", Icons.inventory_2_outlined, '/ver'),
          ],
        ),
      ),
    );
  }

  Widget _botonMenu(BuildContext context, String texto, IconData icono, String ruta) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF722F37), // Botón color vino
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () => Navigator.pushNamed(context, ruta),
      icon: Icon(icono),
      label: Text(texto, style: const TextStyle(fontSize: 18)),
    );
  }
}