import 'package:flutter/material.dart';
import 'guardardatosdiccionario.dart';

class CapturaProductos extends StatefulWidget {
  @override
  _CapturaProductosState createState() => _CapturaProductosState();
}

class _CapturaProductosState extends State<CapturaProductos> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _catCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      GuardarDatosAgente.registrarProducto(
        _nombreCtrl.text,
        _catCtrl.text,
        double.parse(_precioCtrl.text),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Producto guardado con éxito")),
      );
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nuevo Producto", style: TextStyle(color: Colors.white)), 
        backgroundColor: Color(0xFF722F37),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _inputField("Nombre del Producto", _nombreCtrl, Icons.edit),
              _inputField("Categoría (Papelería, Libros, etc.)", _catCtrl, Icons.category),
              _inputField("Precio", _precioCtrl, Icons.attach_money, teclado: TextInputType.number),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green[800], padding: EdgeInsets.all(15)),
                onPressed: _guardar,
                child: Text("GUARDAR EN DICCIONARIO", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label, TextEditingController ctrl, IconData icono, {TextInputType teclado = TextInputType.text}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: ctrl,
        keyboardType: teclado,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icono),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (value) => value!.isEmpty ? "Campo requerido" : null,
      ),
    );
  }
}