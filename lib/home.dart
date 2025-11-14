import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:testefluttergodoy/banco/restauranteDAO.dart';
import 'package:testefluttergodoy/restaurante.dart';

import 'banco/usuarioDAO.dart';

class telaHome extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => telaHomeState();
}

class telaHomeState extends State<telaHome> {
  final nome = UsuarioDAO.usuarioLogado.nome;

  List<Restaurante> restaurantes = [];

  Future<void> carregarRestaurantes() async {
    final lista = await RestauranteDAO.listarTodos();
    setState(() {
      restaurantes = lista;
    });
  }

  @override
  void initState() {
    super.initState();
    carregarRestaurantes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey,


      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,

        title: Row(
          children: [
            // LOGO
            Image.asset(
              "assets/coisa.png",
              height: 45,
            ),

            SizedBox(width: 12),


            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Olá, Senhor $nome!",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "Bem-vindo ao Coisa Food"
                      ,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          Icon(Icons.person, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),


      body: SingleChildScrollView(
        child: Column(
          children: [

            // Carrossel de imagens 1
            ImagensSlider(
              imagens: [
                "assets/banner.png",
              ],
            ),

            SizedBox(height: 20),

            // Título 1
            Text(
              'Região da comida:',
              style: TextStyle(color: Colors.yellow, fontSize: 20),
            ),

            // Carrossel de imagens 1
            ImagensSlider(
              imagens: [
                "assets/banara.png",
                "assets/banfran.png",
                "assets/banmexico.png",
                "assets/banpt.png",
              ],
            ),

            SizedBox(height: 30),

            // Título 2
            Text(
              'Mais recomendados:',
              style: TextStyle(color: Colors.yellow, fontSize: 20),
            ),

            // Carrossel 2
            CarrosselView(
              imagens: [
                "assets/macarrao.png",
                "assets/burg.png",
                "assets/taco.png",
                "assets/arabe.png"
              ],
            ),
            SizedBox(height: 20,),
            Text('Últimos Restaurantes', style: TextStyle(fontSize: 20, color: Colors.yellow),),

            SizedBox(height: 20),
            // Carrossel 2
            CarrosselView(
              imagens: [
                "assets/fran.png",
                "assets/mexican.png",
                "assets/restarab.png",
                "assets/herois.png"
              ],
            ),
          ],

        ),

      ),
    );
  }
}



class ImagensSlider extends StatelessWidget {
  final List<String> imagens;

  ImagensSlider({required this.imagens});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        itemCount: imagens.length,
        controller: PageController(viewportFraction: 0.85),
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage(imagens[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ImagensSlider2 extends StatelessWidget {
  final List<String> imagens;

  ImagensSlider2({required this.imagens});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        itemCount: imagens.length,
        controller: PageController(viewportFraction: 0.85),
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage(imagens[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}



class CarrosselView extends StatelessWidget {
  final List<String> imagens;

  CarrosselView({required this.imagens});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      width: double.infinity,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.45),
        itemCount: imagens.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                imagens[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

}

class CarrosselView2 extends StatelessWidget {
  final List<String> imagens;

  CarrosselView2({required this.imagens});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      width: double.infinity,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.45),
        itemCount: imagens.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                imagens[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
