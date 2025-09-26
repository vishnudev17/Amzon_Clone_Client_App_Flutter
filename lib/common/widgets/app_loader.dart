import 'package:flutter/material.dart';

class AppLoader extends StatelessWidget {
  final Color color;
  const AppLoader({super.key, required this.color});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(color),
        strokeWidth: 3,
      ),
    );
  }
}
