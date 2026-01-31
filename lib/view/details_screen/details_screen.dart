import 'package:e_commerce_app/model/prodect_model.dart';
import 'package:flutter/material.dart';

class PhotoDetail extends StatelessWidget {
  final PhotoModel photo;

  const PhotoDetail({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          photo.author,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.cyan[900],
      ),
      body: Center(child: Image.network(photo.imageUrl)),
    );
  }
}
