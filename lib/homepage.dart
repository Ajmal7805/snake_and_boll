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
  int speed = 300;
  List<int> obstacles = [];
  int currentscore = 0;
  List<int> snakepos = [21, 22, 23];
  int foodpos = Random().nextInt(400);
  int currentlevel = 1;
  int foodeaten = 0;
  var currentdirrection = Snakedirection.right;
  Timer? gametimer;

  // 🧩 Generate food only on safe positions
  int generateSafeFoodPosition() {
    int newFoodPos = Random().nextInt(totalnumberofsquares);
    while (snakepos.contains(newFoodPos) ||
        obstacles.contains(newFoodPos) ||
        isBorderPosition(newFoodPos)) {
      newFoodPos = Random().nextInt(totalnumberofsquares);
    }
    return newFoodPos;
  }

  // 🧩 Helper to detect border cells
  bool isBorderPosition(int index) {
    int row = index ~/ rowsize;
    int col = index % rowsize;
    return row == 0 || row == rowsize - 1 || col == 0 || col == rowsize - 1;
  }

  // 🟢 Start the game
  void startgame() {
    gamehasstarted = true;
    applylevelsettings();
    gametimer = Timer.periodic(Duration(milliseconds: speed), (timer) {
      setState(() {
        movesnake();

        if (gameover()) {
          timer.cancel();
          showGameOverDialog();
        }
      });
    });
  }

  // 🧩 Apply level-based rules
  void applylevelsettings() {
    switch (currentlevel) {
      case 1:
        speed = 300;
        obstacles = [];
        break;
      case 2:
        speed = 250;
        obstacles = [];
        break;
      case 3:
        speed = 250;
        obstacles = [
          45,
          46,
          47,
          48,
          49,
          50,
          51,
          52,
          53,
          54,

          117,
          137,
          157,
          177,
          197,
          217,
          237,
          257,
          277,
          297,
          62,
          82,
          102,
          122,
          142,
          162,
          182,
          202,
          222,
          242,
          262,
          282,
          


          
        
          325,
          326,
          327,
          328,
          329,
          330,
          331,
          332,
          333,
          334,
          335,
          336,
        ];
        break;
      case 4:
        speed = 250;
        obstacles = [
          45,
          46,
          47,
          48,
          49,
          50,
          51,
          52,
          53,
          54,

          117,
          137,
          157,
          177,
          197,
          217,
          237,
          257,
          277,
          297,
          62,
          82,
          102,
          122,
          142,
          162,
          182,
          202,
          222,
          242,
          262,
          282,
          


          
        
          325,
          326,
          327,
          328,
          329,
          330,
          331,
          332,
          333,
          334,
          335,
          336,
          90,
          110,
          130,
          150,
          230,
          250,
          270,
          290,
          310,
          205,
          206,
          207,
          208,
          209,
          213,
          214,
          215,
          216,

        ];
        break;
  
      default:
    }
  }

  // 🧩 Eat food and handle level progress
  void eatfood() {
    currentscore++;
    foodeaten++;
    foodpos = generateSafeFoodPosition();

    if (currentscore == 10 && currentlevel == 1) {
      gametimer?.cancel();
      gamehasstarted = false;
      showNextLevelPopup(2);
    } else if (currentscore == 20 && currentlevel == 2) {
      gametimer?.cancel();
      gamehasstarted = false;
      showNextLevelPopup(3);
    } else if (currentscore == 30 && currentlevel == 3) {
      gametimer?.cancel();
      gamehasstarted = false;
      showNextLevelPopup(4);
    } else if (currentscore == 40 && currentlevel == 4) {
      gametimer?.cancel();
      gamehasstarted = false;
      
    }
  }

  // 🟢 Move snake logic
  void movesnake() {
    switch (currentdirrection) {
      case Snakedirection.right:
        if (snakepos.last % rowsize == 19) {
          snakepos.add(snakepos.last + 1 - rowsize);
        } else {
          snakepos.add(snakepos.last + 1);
        }
        break;
      case Snakedirection.left:
        if (snakepos.last % rowsize == 0) {
          snakepos.add(snakepos.last - 1 + rowsize);
        } else {
          snakepos.add(snakepos.last - 1);
        }
        break;
      case Snakedirection.up:
        if (snakepos.last < rowsize) {
          snakepos.add(snakepos.last - rowsize + totalnumberofsquares);
        } else {
          snakepos.add(snakepos.last - rowsize);
        }
        break;
      case Snakedirection.down:
        if (snakepos.last + rowsize > totalnumberofsquares) {
          snakepos.add(snakepos.last + rowsize - totalnumberofsquares);
        } else {
          snakepos.add(snakepos.last + rowsize);
        }
        break;
    }

    if (snakepos.last == foodpos) {
      eatfood();
    } else {
      snakepos.removeAt(0);
    }
  }

  // 🧩 Game over checks
  bool gameover() {
    int head = snakepos.last;
    List<int> bodysnake = snakepos.sublist(0, snakepos.length - 1);

    // Border collision (for level >= 2)
    if (currentlevel >= 2) {
      int row = head ~/ rowsize;
      int col = head % rowsize;
      if (row == 0 || row == rowsize - 1 || col == 0 || col == rowsize - 1) {
        return true;
      }
    }

    // Obstacle collision
    if (obstacles.contains(head)) return true;

    // Self collision
    if (bodysnake.contains(head)) return true;

    return false;
  }

  // 🧩 Start next level safely inside border
  void startNextLevel(int level) {
    setState(() {
      currentlevel = level;
      gamehasstarted = true;
      applylevelsettings();

      if (currentlevel >= 2) {
        int start = rowsize + 1;
        snakepos = [start, start + 1, start + 2];
      } else {
        snakepos = [21, 22, 23];
      }

      currentdirrection = Snakedirection.right;
      foodpos = generateSafeFoodPosition();
    });
    startgame();
  }

  // 🧩 Level popup
  void showNextLevelPopup(int nextLevel) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('🎯 Level $nextLevel Unlocked!'),
          content: Text('Ready to start Level $nextLevel?'),
          actions: [
            MaterialButton(
              color: Colors.pink,
              onPressed: () {
                Navigator.of(context).pop();
                startNextLevel(nextLevel);
              },
              child: const Text("Start Level"),
            ),
          ],
        );
      },
    );
  }

  // 🧩 Game over popup
  void showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Game Over', style: TextStyle(color: Colors.red)),
          content: Text('Your final score is $currentscore'),
          actions: [
            MaterialButton(
              onPressed: () {
                Navigator.of(context).pop();
                resetGame();
              },
              color: Colors.pink,
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  // 🧩 Reset the entire game
  void resetGame() {
    setState(() {
      snakepos = [21, 22, 23];
      foodpos = generateSafeFoodPosition();
      currentdirrection = Snakedirection.right;
      gamehasstarted = false;
      currentscore = 0;
      currentlevel = 1;
      foodeaten = 0;
      obstacles = [];
    });
  }

  // 🟢 UI build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Current Score',
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    '$currentscore',
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Level $currentlevel',
                    style: const TextStyle(color: Colors.yellow),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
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
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: rowsize,
                ),
                itemBuilder: (context, index) {
                  // Draw snake
                  if (index == snakepos.last) {
                    return SnakePixel(snkeheadcolor: Colors.red);
                  } else if (snakepos.contains(index)) {
                    return SnakePixel(snkeheadcolor: Colors.white);
                  }
                  // Draw food
                  else if (foodpos == index) {
                    return const FoodPixel();
                  }
                  // Draw border (white for level >= 2)
                  else if (currentlevel >= 2 && isBorderPosition(index)) {
                    return BlankPixel(color: Colors.white);
                  }
                  // Draw obstacles (purple)
                  else if (obstacles.contains(index)) {
                    return BlankPixel(color: Colors.white);
                  }
                  // Blank cell
                  else {
                    return BlankPixel(color: Colors.grey[900], );
                  }
                },
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: MaterialButton(
                onPressed: gamehasstarted ? () {} : startgame,
                color: gamehasstarted ? Colors.grey : Colors.pink,
                child: const Text("Start"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
