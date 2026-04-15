import 'package:flutter/material.dart';
import 'veiculo.dart';

class VeiculoListaScreen extends StatefulWidget {
  const VeiculoListaScreen({super.key});

  @override
  State<VeiculoListaScreen> createState() => _VeiculoListaScreenState();
}

class _VeiculoListaScreenState extends State<VeiculoListaScreen> {
  final List<Veiculo> _dadosOriginais = [
    Veiculo(fabricante: "Toyota", modelo: "Corolla", ano: 2020),
    Veiculo(fabricante: "Honda", modelo: "Civic", ano: 2019),
    Veiculo(fabricante: "Ford", modelo: "Focus", ano: 2018),
    Veiculo(fabricante: "Chevrolet", modelo: "Onix", ano: 2021),
    Veiculo(fabricante: "Volkswagen", modelo: "Golf", ano: 2017),
    Veiculo(fabricante: "Hyundai", modelo: "HB20", ano: 2022),
    Veiculo(fabricante: "Fiat", modelo: "Argo", ano: 2020),
    Veiculo(fabricante: "Renault", modelo: "Kwid", ano: 2021),
    Veiculo(fabricante: "Nissan", modelo: "Versa", ano: 2019),
    Veiculo(fabricante: "Peugeot", modelo: "208", ano: 2022),
  ];  


  List<Veiculo> _veiculosExibidos = [];

  void _refreshLista() {
    setState(() {
      _veiculosExibidos = List.from(_dadosOriginais);
    });
  }

  void _removerVeiculo(int index) {
    setState(() {
      _veiculosExibidos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Listagem de Veículos"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView.builder(
        itemCount: _veiculosExibidos.length,
        itemBuilder: (context, index) {
          final veiculo = _veiculosExibidos[index];
          
          return Container(
            height: 100,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
              ],
            ),
            child: Row(
              children: [
                // 1. Placeholder (3/9 do espaço)
                const Expanded(
                  flex: 3,
                  child: Placeholder(color: Colors.grey),
                ),

                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          veiculo.modelo,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text("Fabricante: ${veiculo.fabricante}"),
                        Text("Ano: ${veiculo.ano}"),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  flex: 1,
                  child: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => _removerVeiculo(index),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refreshLista,
        tooltip: 'Atualizar Lista',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}