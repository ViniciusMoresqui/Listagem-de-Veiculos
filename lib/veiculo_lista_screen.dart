import 'package:flutter/material.dart';

class VeiculoListaScreen extends StatefulWidget {
  const VeiculoListaScreen({super.key});

  @override
  State<VeiculoListaScreen> createState() => _VeiculoListaScreenState();
}

class _VeiculoListaScreenState extends State<VeiculoListaScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          title: Center(child: Text("Listagem de Veículos")),
        ),
      
        body: Column(
          children: [
            Flexible(
              child: Align(
                alignment: const Alignment(0.9, 0.9), 
                child: SizedBox(
                  width: 70,
                  height: 70,
                  child: FloatingActionButton(
                    backgroundColor: Colors.blue,
                    onPressed: () {
                      setState(() {
                  
                          
                      });
                    },
                    child: const Icon(Icons.refresh, color: Colors.white), // Adicionei um ícone padrão
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}