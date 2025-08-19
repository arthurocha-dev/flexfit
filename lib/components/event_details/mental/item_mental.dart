import 'package:flutter/material.dart';

class ItemMental extends StatelessWidget {
  final String title;
  final String image;
  final Function() fn;
  const ItemMental({
    super.key,
    required this.title,
    required this.image,
    required this.fn,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: fn,
      borderRadius: BorderRadius.circular(15),
      splashColor: Colors.black26,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          width: 160,
          height: 200,
          child: Stack(
            children: [
              // 📸 Imagem de fundo
              Container(
                height: 200,
                width: double.infinity,
                child: Image.asset(image, fit: BoxFit.cover),
              ),

              // 🏷️ Barra com o título da comida
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  color: Colors.black54, // semi-transparente
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.fade,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
