
import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/lista.dart';

class Datos extends StatefulWidget{
  const Datos({super.key});
   @override
   State<StatefulWidget> createState() => _DatosState();    
}

class Item{
  final String producto;
  final String descripcion;
  final String precio;

  Item(this.producto, this.descripcion, this.precio);
}

class _DatosState extends State<Datos>{
  TextEditingController pro = TextEditingController();
  TextEditingController des = TextEditingController();
  TextEditingController pre = TextEditingController();

  List<Item> items = [];

  void _agregar(){
    setState(() {
      String p = pro.text;
      String d = des.text;
      String pr = pre.text;
      if(p.isNotEmpty && d.isNotEmpty && pr.isNotEmpty){
        items.add(Item(p, d, pr));
        pro.clear();
        des.clear();
        pre.clear();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("datos agregados"),
          backgroundColor: Colors.green,
        ));
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Complete los campos"),
          backgroundColor: Colors.red,
        ));
      }
    });
  }

  void _enviar()async{
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Lista(
          items: items,
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos'),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _enviar,
            icon: const Icon(Icons.list),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15)
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  TextField(
                    controller: pro,
                    decoration: InputDecoration(
                      labelText: 'Escribe el producto',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10,),
                  TextField(
                    controller: des,
                    decoration: InputDecoration(
                      labelText: 'Descripcion producto', 
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10,),
                  TextField(
                    controller: pre,
                    decoration: InputDecoration(
                      labelText: 'Precio del producto',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20,),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _agregar,
                      label: Text("Agregar")
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}