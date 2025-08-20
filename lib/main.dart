import 'package:flutter/material.dart';

// 🔹 Part 2 - Dart Fundamentals
void dartExamples() {
  // 1. mao ni ang pag declare sa variables
  int age = 20;
  double grade = 92.5;
  String name = "Elyn"; 
  bool isStudent = true;

  print("Variables:");
  print("Age: $age, Grade: $grade, Name: $name, Student: $isStudent");

  //List Example ni siya
  List<String> fruits = ["Grapes", "Orange", "Peach"];
  print("\nFruits list:");
  for (var fruit in fruits) {
    print(fruit);
  }

  // For loop ni siya
  print("\nFor loop:");
  for (int i = 1; i <= 5; i++) {
    print("Number $i");
  }

  //While loop ni nga part
  print("\nWhile loop:");
  int i = 1;
  while (i <= 5) {
    print("Count $i");
    i++;
  }

  // pag declare sa final & const
  final String university = "Mater Dei College"; // runtime constant
  const String country = "Philippines"; // compile-time constant
  print("\nFinal: $university, Const: $country");
}


void main() {
  dartExamples(); // This will output on terminal
  runApp(const MyApp()); // Kani output will display at the ui
}

// body ni sa Flutter UI
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Prelim App",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Prelim App"),
          backgroundColor: Colors.blue, // AppBar color
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                "Steps to setup Flutter/Dart:\n"
                "1. Install Flutter SDK\n"
                "2. Set PATH environment variable\n"
                "3. Install Android Studio / VS Code\n"
                "4. Run: flutter create project_name\n"
                "5. Run: flutter run",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
              Text(
                "The Difference between Flutter & Dart:\n"
                "- Dart is the programming language.\n"
                "- Flutter is the framework that uses Dart\n"
                "  to build cross-platform apps.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.deepPurple),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.blueGrey, // BottomNav color
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}


 