import 'package:flutter/material.dart';

class SnakePixel extends StatelessWidget {
  final Color snkeheadcolor;
  const SnakePixel({super.key, required this.snkeheadcolor});

  @override
  Widget build(BuildContext context) {
    return  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color:snkeheadcolor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
  }
}