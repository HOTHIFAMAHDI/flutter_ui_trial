import 'package:flutter/material.dart';
import 'category_card.dart';

class CategoryGrid extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {
      'title': 'Food Delivery',
      'subtitle': 'Forget Hunger',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'Absher',
      'subtitle': 'On Demand Delivery',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'Stores',
      'subtitle': 'Best Products',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'Stores',
      'subtitle': 'Best Products',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'Wedding and event sacrifices',
      'subtitle': 'Wedding and event sacrifices',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'My Medicine',
      'subtitle': 'Medicine to you',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
    {
      'title': 'Gas Store',
      'subtitle': 'Order your gas cylinder',
      'imageUrl':
          'https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
    },
  ];

  final List<Color> cardColors = [const Color.fromARGB(255, 255, 255, 255)];

  CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.8,
      ),
      delegate: SliverChildBuilderDelegate((BuildContext context, int index) {
        return CategoryCard(
          title: categories[index]['title']!,
          subtitle: categories[index]['subtitle']!,
          imageUrl: categories[index]['imageUrl']!,
          color: cardColors[index % cardColors.length],
        );
      }, childCount: categories.length),
    );
  }
}
