import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage());
  }
}

class ProductPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Barra superior
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_back),
                  Text(
                    "Aplicación",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.star_border),
                ],
              ),
            ),

            Center(
              child: Image.network(
                "https://i.pinimg.com/1200x/68/aa/5e/68aa5e39bafd44871c71df3f91575352.jpg",
                height: 200,
              ),
            ),

            SizedBox(height: 20),

            //Pequeña descripcion
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Descripción",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    """Los gatos son una de las criaturas más hermosas y fascinantes que existen. Su elegancia natural se nota en cada movimiento: caminan con una suavidad casi perfecta, como si flotaran en el aire. Sus ojos, grandes y brillantes, pueden ser verdes, azules, amarillos o incluso de distintos colores, y siempre parecen guardar un pequeño misterio. Cuando te miran, es como si entendieran más de lo que imaginamos.""",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            //Colores
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Color:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      colorCircle(const Color.fromARGB(255, 255, 0, 8)),
                      SizedBox(width: 10),
                      colorCircle(const Color.fromARGB(255, 166, 1, 255)),
                      SizedBox(width: 10),
                      colorCircle(const Color.fromARGB(255, 250, 116, 255)),
                      SizedBox(width: 10),
                      colorCircle(const Color.fromARGB(255, 0, 255, 247)),
                    ],
                  ),
                ],
              ),
            ),

            Spacer(),

            //Botones inferiores
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text("Add to Cart"),
                    ),
                  ),

                  SizedBox(width: 10),

                  //corazón
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.favorite_border),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Circulos
  Widget colorCircle(Color color) {
    return Container(
      height: 30,
      width: 30,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
