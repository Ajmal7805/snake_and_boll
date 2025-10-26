import 'dart:async';
import 'package:flutter/material.dart';
import 'package:snake_and_boll/blank_pixel.dart';
import 'package:snake_and_boll/food_pixel.dart';
import 'package:snake_and_boll/snake_pixel.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

enum Snakedirection { up, down, left, right }

class _HomepageState extends State<Homepage> {
  int rowsize = 10;
  int totalnumberofsquares = 100;
  List<int> snakepos = [0, 1, 2];
  int foodpos = 55;
  var currentdirrection = Snakedirection.right;
  void startgame() {
    Timer.periodic(Duration(milliseconds: 200), (timer) {
      setState(() {
        movesnake();
      });
    });
  }

  void movesnake() {
    switch (currentdirrection) {
      case Snakedirection.right:
        {
          if (snakepos.last % rowsize == 9) {
            snakepos.add(snakepos.last + 1 - rowsize);
          }
          else{
            snakepos.add(snakepos.last + 1);
          }
          snakepos.removeAt(0);
        }

        break;
      case Snakedirection.left:
        {
          snakepos.add(snakepos.last - 1);
          snakepos.removeAt(0);
        }

        break;
      case Snakedirection.up:
        {
          snakepos.add(snakepos.last - rowsize);
          snakepos.removeAt(0);
        }

        break;
      case Snakedirection.down:
        {
          snakepos.add(snakepos.last + rowsize);
          snakepos.removeAt(0);
        }

        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(child: Container()),
          Expanded(
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                if (details.delta.dy > 0 &&
                    currentdirrection != Snakedirection.up) {
                  currentdirrection = Snakedirection.down;
                } else if (details.delta.dy < 0 &&
                    currentdirrection != Snakedirection.down) {
                  currentdirrection = Snakedirection.up;
                }
              },
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx > 0 &&
                    currentdirrection != Snakedirection.left) {
                  currentdirrection = Snakedirection.right;
                } else if (details.delta.dx < 0 &&
                    currentdirrection != Snakedirection.right) {
                  currentdirrection = Snakedirection.left;
                }
              },
              child: GridView.builder(
                itemCount: totalnumberofsquares,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: rowsize,
                ),
                itemBuilder: (context, index) {
                  if (snakepos.contains(index)) {
                    return SnakePixel();
                  } else if (foodpos == index) {
                    return FoodPixel();
                  } else {
                    return BlankPixel();
                  }
                },
              ),
            ),
            flex: 3,
          ),
          Expanded(
            child: Container(
              child: Center(
                child: MaterialButton(
                  onPressed: startgame,
                  color: Colors.pink,
                  child: Text("Start"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
