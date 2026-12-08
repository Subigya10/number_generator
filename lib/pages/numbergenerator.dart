
import 'dart:math';
import 'package:material_ui/material_ui.dart';

class numbergenerator extends StatefulWidget {
  const numbergenerator({super.key});

  @override
  State<numbergenerator> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<numbergenerator> {
  int number1 = Random().nextInt(100) + 1;
  int number2 = Random().nextInt(100) + 1;

  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  String result = "";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    number1 = Random().nextInt(100) + 1;
    number2 = Random().nextInt(100) + 1;

    while (number1 == number2) {
      number2 = Random().nextInt(100) + 1;
    }
  }

  void checkAnswer(int selectedNumber) {
    if (attempts >= 10) {
      return;
    }

    setState(() {
      attempts++;

      if (selectedNumber == max(number1, number2)) {
        correct++;
        result = "Correct!";
      } else {
        incorrect++;
        result = "Incorrect!";
      }

      if (attempts == 10) {
  if (correct >= 6) {
    result += "\nYou Win!";
  } else if (correct == 5) {
    result += "\nIt's a Draw!";
  } else {
    result += "\nYou Lose!";
  }
} else {
  generateNumbers();
}
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      attempts = 0;
      result = "";
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,

      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text("Number Generator"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            Text(
              "Attempts: $attempts/10",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                GestureDetector(
                  onTap: () {
                    checkAnswer(number1);
                  },
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: Text(
                      "$number1",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    checkAnswer(number2);
                  },
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: Text(
                      "$number2",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Text(
              "Result",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            Text(
              "Correct: $correct",
              style: TextStyle(
                fontSize: 22,
                color: Colors.yellow,
              ),
            ),

            Text(
              "Incorrect: $incorrect",
              style: TextStyle(
                fontSize: 22,
                color: Colors.yellow,
              ),
            ),

            Text(
              result,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            ElevatedButton(
              onPressed: resetGame,
              child: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
