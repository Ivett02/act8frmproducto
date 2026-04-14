import 'package:flutter/material.dart';
import 'diccionarioproducto.dart';

class VerProductos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Inventario Tinta y Hojas", style: TextStyle(color: Colors.white)), 
        backgroundColor: Color(0xFF722F37),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: datosProducto.isEmpty
          ? Center(child: Text("No hay productos registrados."))
          : ListView.builder(
              itemCount: datosProducto.length,
              itemBuilder: (context, index) {
                int clave = datosProducto.keys.elementAt(index);
                var p = datosProducto[clave]!;
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(p.id.toString())),
                    title: Text(p.nombre, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(p.categoria),
                    trailing: Text("\$${p.precio}", style: TextStyle(color: Colors.green[700], fontSize: 16)),
                  ),
                );
              },
            ),
    );
  }
}