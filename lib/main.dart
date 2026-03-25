
 // import  do material
import 'package:flutter/material.dart';

//etapa1 - esqueleto da tela

void main() => runApp(MaterialApp(
  home: ChurrascoApp(),
));

class ChurrascoApp extends StatelessWidget {

  String _resultado = "";
  void _calcular(){

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold( // o esqueleto visual da tela - com a tag <html>

    appBar : AppBar (
      title: Text("Calculadora de Churras")
    ),

  body: Padding(
    padding: EdgeInsets.all(16.0),
    child: Column(
      children: [
        // aqui é onde vao estar nossos elementos (widgets)
      Text(
        "Bem-vindo à Calculadora de Churras!!!! 🍖",
        style: TextStyle(fontSize: 18),
      ),
      SizedBox(height: 24),

       Text(
        "Informe o número de convidados 👨👩:",
        style: TextStyle(fontSize: 18),
      ),
      SizedBox(height: 20),
      TextField (
        decoration: InputDecoration(
          labelText: "Quantidade de Molieres:",
          border: OutlineInputBorder(),

        ),
        keyboardType: TextInputType.number,
      ),
      SizedBox(height: 16),

      TextField (
        decoration: InputDecoration(
          labelText: "Quantidade de Omens:",
          border: OutlineInputBorder(),

        ),
        keyboardType: TextInputType.number,
      ),
      SizedBox(height: 16),
      ElevatedButton(
        onPressed: _calcular,
        child: Text("Calcular"),
      ),
      SizedBox(height:36),
      Text(
        _resultado,
        style: TextStyle(fontSize: 16),
        textAlign: TextAlign.center,
      ),
      ],

    ),
  ),


    );
  }
}