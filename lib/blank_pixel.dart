import 'package:flutter/material.dart';

class BlankPixel extends StatelessWidget {
  final Color? color;
  const BlankPixel({super.key, this.color});    

  @override
  Widget build(BuildContext context) {
    return  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
  }
}