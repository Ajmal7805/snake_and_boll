import 'dart:async';
import 'dart:math';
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
  bool gamehasstarted = false;
  int rowsize = 20;
  int totalnumberofsquares = 400;
  int currentscore = 0;
  List<int> snakepos = [0, 1, 2];
  int foodpos = Random().nextInt(400);
  var currentdirrection = Snakedirection.right;
  void startgame() {
    gamehasstarted=true;
    Timer.periodic(Duration(milliseconds: 200), (timer) {
      setState(() {
        movesnake();
        if (gameover()) {
          timer.cancel();
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return AlertDialog(
                title: Text('Game over', style: TextStyle(color: Colors.red)),
                content: Text('Your score is $currentscore'),
                actions: [
                  MaterialButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      newgame();
                    },
                    color: Colors.pink,
                    child: Text('Play Again'),
                  ),
                ],
              );
            },
          );
        }
      });
    });
  }
  void newgame(){
    setState(() {
      snakepos=[0,1,2];
      foodpos=Random().nextInt(100);
      currentdirrection=Snakedirection.right;
      gamehasstarted=false;
      currentscore=0;
    });
  }

  void eatfood() {
    currentscore++;
    while (snakepos.contains(foodpos)) {
      foodpos = Random().nextInt(totalnumberofsquares);
    }
  }

  void movesnake() {
    switch (currentdirrection) {
      case Snakedirection.right:
        {
          if (snakepos.last % rowsize == 19) {
            snakepos.add(snakepos.last + 1 - rowsize);
          } else {
            snakepos.add(snakepos.last + 1);
          }
        }

        break;
      case Snakedirection.left:
        {
          if (snakepos.last % rowsize == 0) {
            snakepos.add(snakepos.last - 1 + rowsize);
          } else {
            snakepos.add(snakepos.last - 1);
          }
        }

        break;
      case Snakedirection.up:
        {
          if (snakepos.last < rowsize) {
            snakepos.add(snakepos.last - rowsize + totalnumberofsquares);
          } else {
            snakepos.add(snakepos.last - rowsize);
          }
        }

        break;
      case Snakedirection.down:
        {
          if (snakepos.last + rowsize > totalnumberofsquares) {
            snakepos.add(snakepos.last + rowsize - totalnumberofsquares);
          } else {
            snakepos.add(snakepos.last + rowsize);
          }
        }

        break;
    }
    if (snakepos.last == foodpos) {
      eatfood();
    } else {
      snakepos.removeAt(0);
    }
  }

  bool gameover() {
    List<int> bodysnake = snakepos.sublist(0, snakepos.length - 1);
    if (bodysnake.contains(snakepos.last)) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Current Score ',
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      '$currentscore',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),
                
              ],
            ),
          ),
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
                  if (index == snakepos.last) {
                    return SnakePixel(snkeheadcolor: Colors.red);
                    
                  }
                 else if (snakepos.contains(index)) {
                    return SnakePixel(snkeheadcolor: Colors.white,);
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
                  onPressed:gamehasstarted ? (){} :startgame,
                  color:gamehasstarted ?Colors.grey : Colors.pink,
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
