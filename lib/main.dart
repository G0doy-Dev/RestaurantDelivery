import 'package:flutter/material.dart';
import 'tela_login.dart';

void main() {
  runApp(meuApp());
}

class meuApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Meu app Flutter',
      home: telaLogin(),
    );
  }
}