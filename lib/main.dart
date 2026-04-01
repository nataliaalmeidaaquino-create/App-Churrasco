
 // import  do material
import 'package:flutter/material.dart';

// ETAPA FINAL - ESTILIZAÇÃO 

//etapa1 - esqueleto da tela

void main() => runApp(MaterialApp(
  home: ChurrascoApp(),
));

class ChurrascoApp extends StatefulWidget {
   @override
   _ChurrascoAppState createState() => _ChurrascoAppState();

}

class _ChurrascoAppState extends State<ChurrascoApp>{

  final TextEditingController _homensController = TextEditingController();
   final TextEditingController _mulheresController = TextEditingController();

  String _resultado = "";


  // PALETA DE CORES- cor do fundo, cor do card, cor primaria, cor do texto, cor segundaria
  // RBG, HEX, nome green


static const Color corFundo = Color(0xFFEDE7F6);      
static const Color corCard = Color.fromARGB(255, 178, 141, 224);      
static const Color corPrimaria = Color(0xFF9C27B0);   
static const Color corSecundaria = Color.fromARGB(255, 153, 80, 171); 
static const Color corTexto = Color.fromARGB(255, 61, 24, 69);      
static const Color corTextoCinza = Color.fromARGB(255, 72, 38, 134); 
static const Color corBorda = Color.fromARGB(255, 156, 107, 190);     
    
void _calcular(){
  final int homens = int.tryParse(_homensController.text) ?? 0;
  final int mulheres = int.tryParse(_mulheresController.text) ?? 0;

  if(homens <= 0 && mulheres <= 0){
    setState((){
      _resultado = "Informe ao menos uma pessoa";
    });
    return;
}
  final double totalKg = (homens * 350 + mulheres * 300)/1000;
     setState((){
      _resultado = 
        '$totalKg kg de carne\n'
        '${(totalKg * 0.3).toStringAsFixed(1)} kg de acompanhamento 🥗\n'
        '${homens * 3 + mulheres * 3} unidades de bebida 🍹🍸🍺';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold( // o esqueleto visual da tela - com a tag <html>
    backgroundColor: corFundo,

    appBar : AppBar (
      backgroundColor: corCard,
      elevation: 0,
      centerTitle: true,
      title: Text("✨Calculadora de Churras✨",
       style:TextStyle(
      color:corSecundaria,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.2, ),
    ),
    ),
  

  body: SingleChildScrollView(
    padding: EdgeInsets.all(16.0),
    child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          SizedBox(height: 16,),
        // aqui é nde vao estar nossos elementos (widgets)

      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:corCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color : corBorda, width:1),
        ),
        child:  Text(
        "Informe o número de convidados 👨👩:",
        textAlign: TextAlign.center, 
        style: TextStyle(
          fontSize: 14,
          color:corPrimaria,
          height: 1.5,
        ),
        ),
        ),
      

      SizedBox(height: 28),
     _buildCampo(
      controller: _mulheresController,
      label: 'Quantidade de molieres',
      icone: Icons.person,
     ),
      SizedBox(height: 16),

     _buildCampo(
      controller: _homensController,
      label: 'Quantidade de homens',
      icone: Icons.person_outline,
     ),
      SizedBox(height: 16),

      ElevatedButton(
        onPressed: _calcular,
        style: ElevatedButton.styleFrom(
        backgroundColor: corPrimaria,
        foregroundColor: corCard,
        padding: EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 6,
        shadowColor: corPrimaria.withOpacity(0.5),
        ),
        child: Text(
          "Calcular",
          style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
          ),
        ),
      ),
      SizedBox(height:36),

      if(_resultado.isNotEmpty)
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color:corCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: corTexto,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: corPrimaria,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ]
          ),

child: Column (children: [
  Text(
    ' Voce vai precisar de :',
    style: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color:corTextoCinza,
    ),
        ),
        SizedBox(height: 12),
        Text(
          _resultado,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            height: 2.0,
            color: corSecundaria,
          ),
          ),
        ],)
        ),
        SizedBox(height: 16,),
        Text(
          '350 gr por homens . 300gr por mulher',
          style: TextStyle(fontSize: 12, color: corTextoCinza),
          textAlign: TextAlign.center,
        ),

      ],
    ),
  ),


    );
  }
  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required IconData icone,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(color: corTexto, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: corTextoCinza),
        prefixIcon: Icon(icone, color:corSecundaria),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: corPrimaria, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: corPrimaria, width:2),
        ),
        filled: true,
        fillColor: corCard,
    )
    );
  }
}

  