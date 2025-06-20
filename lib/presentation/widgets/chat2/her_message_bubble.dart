import 'package:flutter/material.dart';

class HerMessageBubble extends StatelessWidget {
  const HerMessageBubble({
    super.key,
    required this.message,
    required this.imageUrl,
  });

  final String message;
  final String imageUrl;
  
  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme; //toma el color del tema actual
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Text(
            message,
            style: TextStyle(
              color: colors.secondaryFixed,
            ),
          ),
        ),
        _ImageBubble(imageUrl: imageUrl),
        SizedBox(height: 15.0),
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {
  const _ImageBubble({
    required this.imageUrl,
  });

  final String imageUrl;

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size; //toma el tamaño de la pantalla

    if (imageUrl.isEmpty) return const SizedBox(); //si no hay imagen, devuelve un sizedbox vacio

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Image.network(imageUrl,
        width: size.width * 0.5, //toma el 50% del ancho de la pantalla
        height: 150, //toma 150 de alto
        fit: BoxFit.cover, //bordes redondeados
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child; //si no hay progreso de carga, devuelve la imagen
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      (loadingProgress.expectedTotalBytes ?? 1)
                  : null,
            ),
          );  
        },
      ),
    );
  }
}