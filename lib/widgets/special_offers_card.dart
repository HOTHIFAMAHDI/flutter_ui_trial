import 'package:flutter/material.dart';

class SpecialOffersCard extends StatelessWidget {
  const SpecialOffersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8.0, 0, 8.0, 8.0),
      child: Container(
        height: 100,
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: ListTile(
            // leading: Icon(Icons.local_offer, color: Colors.deepOrange),
            title: Text(
              'Special Offers',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Check out our latest deals!',
              style: TextStyle(fontSize: 12),
            ),
            trailing: Image.network(
              "https://tse2.mm.bing.net/th/id/OIP.gDrQfNySM1o1FwACDiwbBAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
            ),
          ),
        ),
      ),
    );
  }
}
