import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'special_offers_card.dart';

class ImageSlider extends StatelessWidget {
  const ImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = [
      'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'https://tse3.mm.bing.net/th/id/OIP.W9RFknwcGfgpMFJFhQurjgHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        cs.CarouselSlider(
          options: cs.CarouselOptions(
            height: 220.0,
            autoPlay: true,
            enlargeCenterPage: true,
            aspectRatio: 16 / 9,
            viewportFraction: 0.85,
            autoPlayInterval: const Duration(seconds: 2),
          ),
          items:
           imageUrls
              .map(
                (item) => Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 5.0,
                    vertical: 16.0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    image: DecorationImage(
                      image: NetworkImage(item),
                      fit: BoxFit.cover,
                      onError: (exception, stackTrace) =>
                          const Icon(Icons.error),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(50),
                        blurRadius: 6.0,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        
        ),
        const SpecialOffersCard(),
      ],
    );
  }
}
