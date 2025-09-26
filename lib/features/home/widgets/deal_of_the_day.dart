import 'package:flutter/material.dart';

class DealOfTheDay extends StatefulWidget {
  const DealOfTheDay({super.key});
  @override
  State<StatefulWidget> createState() {
    return _DealOfTheDay();
  }
}

class _DealOfTheDay extends State<DealOfTheDay> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 10, top: 20),
          child: const Text('Deal of the day', style: TextStyle(fontSize: 20)),
        ),
        SizedBox(height: 10),
        Image.asset(
          'assests/images/download.png',
          height: 220,
          fit: BoxFit.fitHeight,
        ),
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 10),
          child: Text('\$1000', style: TextStyle(fontSize: 18)),
        ),
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 10, top: 5, right: 40),
          child: Text(
            'Apple MacBook Air M2',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assests/images/download.png',
                fit: BoxFit.fitHeight,
                height: 100,
                width: 100,
              ),
              Image.asset(
                'assests/images/download.png',
                fit: BoxFit.fitHeight,
                height: 100,
                width: 100,
              ),
            ],
          ),
        ),
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.symmetric(vertical: 15).copyWith(left: 15),
          child: Text(
            'See all deals',
            style: TextStyle(color: Colors.cyan[800]),
          ),
        ),
      ],
    );
  }
}
