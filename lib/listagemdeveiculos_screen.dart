import 'package:flutter/material.dart';

class ListagemdeveiculosScreen extends StatefulWidget {
  const ListagemdeveiculosScreen({super.key});

  @override
  State<ListagemdeveiculosScreen> createState() => _ListagemdeveiculosScreenState();
}

class _ListagemdeveiculosScreenState extends State<ListagemdeveiculosScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: Center(child: Text("Listagem de Veículos")),
      ),

      

    );
  }
}