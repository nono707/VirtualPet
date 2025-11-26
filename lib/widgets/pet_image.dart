import 'package:flutter/material.dart';

class PetImage extends StatelessWidget {
  final String imagePath;

  const PetImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Image.asset(imagePath),
    );
  }
}
