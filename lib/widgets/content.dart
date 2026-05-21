import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    

    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'AlBUM: El Príncipe',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Text(
                  'Cosculluela',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.star,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
          const SizedBox(width: 4),
          const Text(
            '30,000',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );

    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(Colors.blueGrey, Icons.call, 'CALL'),
        _buildButtonColumn(Colors.blueGrey, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(Colors.blueGrey, Icons.share, 'SHARE'),
      ],
    );

    Widget textSection = const Padding(
      padding: EdgeInsets.all(32),
      child: Text(
        'El Príncipe es el álbum debut de estudio del cantante puertorriqueño Cosculluela. Lanzado en diciembre de 2009, es considerado un clásicofundamental del rap y reggaeton latino. Destaca por su lírica cruda, sus emblemáticos punchlines y las colaboraciones de grandes exponentes del género.',
        softWrap: true,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
        ),
      ),
    );

    return ListView(
      children: [
        Image.asset(
          'assets/images/images.webp',
          width: 600,
          height: 240,
          fit: BoxFit.cover,
        ),
        titleSection,
        buttonSection,
        textSection,
      ],
    );
  }

  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

