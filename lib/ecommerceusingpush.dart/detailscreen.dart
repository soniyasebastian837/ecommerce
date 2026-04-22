import 'package:ecommerce/ecommerceusingpush.dart/modalscreen.dart';
import 'package:flutter/material.dart';

class Detailscreen extends StatelessWidget {
  const Detailscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Shoppingmodel shoppingmodels =
        ModalRoute.of(context)!.settings.arguments as Shoppingmodel;
    return Scaffold(
      appBar: AppBar(title: Text(shoppingmodels.brand)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            shoppingmodels.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shoppingmodels.name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
