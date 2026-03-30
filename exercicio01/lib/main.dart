import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Veiculo {
  String marca;
  String modelo;
  int ano;
  int numeroRodas;
  int capacidadeTanque;
  int numeroAssentos;
  double capacidadePortaMalas;

  Veiculo({
    required this.marca,
    required this.modelo,
    required this.ano,
    required this.numeroRodas,
    required this.capacidadeTanque,
    required this.numeroAssentos,
    required this.capacidadePortaMalas,
  });

  String mensagem() {
    return '''
Marca: $marca
Modelo: $modelo
Ano: $ano
Rodas: $numeroRodas
Tanque: $capacidadeTanque
Assentos: $numeroAssentos
Porta-malas: $capacidadePortaMalas
''';
  }
}

class Moto extends Veiculo {
  bool temBau;
  bool temReboque;

  Moto({
    required String marca,
    required String modelo,
    required int ano,
    required int capacidadeTanque,
    required this.temBau,
    required this.temReboque,
  }) : super(
          marca: marca,
          modelo: modelo,
          ano: ano,
          numeroRodas: 2,
          capacidadeTanque: capacidadeTanque,
          numeroAssentos: 2,
          capacidadePortaMalas: temReboque ? 50 : 0,
        );

  @override
  String mensagem() {
    return "Moto:\n${super.mensagem()}Baú: $temBau\nReboque: $temReboque";
  }
}

class Triciclo extends Moto {
  Triciclo({
    required String marca,
    required String modelo,
    required int ano,
    required int capacidadeTanque,
    required bool temBau,
    required bool temReboque,
  }) : super(
          marca: marca,
          modelo: modelo,
          ano: ano,
          capacidadeTanque: capacidadeTanque,
          temBau: temBau,
          temReboque: temReboque,
        ) {
    numeroRodas = 3;
  }

  @override
  String mensagem() {
    return "Triciclo:\n${super.mensagem()}";
  }
}

class Caminhao extends Veiculo {
  double capacidadeCarga;

  Caminhao({
    required String marca,
    required String modelo,
    required int ano,
    required int capacidadeTanque,
    required this.capacidadeCarga,
  }) : super(
          marca: marca,
          modelo: modelo,
          ano: ano,
          numeroRodas: 6,
          capacidadeTanque: capacidadeTanque,
          numeroAssentos: 3,
          capacidadePortaMalas: 0,
        );

  @override
  String mensagem() {
    return "Caminhão:\n${super.mensagem()}Carga: $capacidadeCarga";
  }
}

class Onibus extends Veiculo {
  bool temLeito;
  bool temBanheiro;
  int numeroFuncionarios;

  Onibus({
    required String marca,
    required String modelo,
    required int ano,
    required int capacidadeTanque,
    required int numeroAssentos,
    required this.temLeito,
    required this.temBanheiro,
    required this.numeroFuncionarios,
  }) : super(
          marca: marca,
          modelo: modelo,
          ano: ano,
          numeroRodas: 6,
          capacidadeTanque: capacidadeTanque,
          numeroAssentos: numeroAssentos,
          capacidadePortaMalas: 100,
        );

  @override
  String mensagem() {
    return "Ônibus:\n${super.mensagem()}Leito: $temLeito\nBanheiro: $temBanheiro\nFuncionários: $numeroFuncionarios";
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TelaPrincipal(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  @override
  _TelaPrincipalState createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  String texto = "Clique em um botão";

  void mostrarMensagem(String msg) {
    setState(() {
      texto = msg;
    });
  }

  @override
  Widget build(BuildContext context) {
    Moto moto = Moto(
      marca: "Honda",
      modelo: "CG 160",
      ano: 2022,
      capacidadeTanque: 16,
      temBau: true,
      temReboque: false,
    );

    Triciclo triciclo = Triciclo(
      marca: "Yamaha",
      modelo: "Trike",
      ano: 2021,
      capacidadeTanque: 18,
      temBau: false,
      temReboque: true,
    );

    Caminhao caminhao = Caminhao(
      marca: "Volvo",
      modelo: "FH",
      ano: 2020,
      capacidadeTanque: 300,
      capacidadeCarga: 20000,
    );

    Onibus onibus = Onibus(
      marca: "Mercedes",
      modelo: "Marcopolo",
      ano: 2019,
      capacidadeTanque: 400,
      numeroAssentos: 50,
      temLeito: true,
      temBanheiro: true,
      numeroFuncionarios: 2,
    );

    return Scaffold(
      appBar: AppBar(title: Text("POO Veículos")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => mostrarMensagem(moto.mensagem()),
              child: Text("Moto"),
            ),
            ElevatedButton(
              onPressed: () => mostrarMensagem(triciclo.mensagem()),
              child: Text("Triciclo"),
            ),
            ElevatedButton(
              onPressed: () => mostrarMensagem(caminhao.mensagem()),
              child: Text("Caminhão"),
            ),
            ElevatedButton(
              onPressed: () => mostrarMensagem(onibus.mensagem()),
              child: Text("Ônibus"),
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(texto),
              ),
            )
          ],
        ),
      ),
    );
  }
}