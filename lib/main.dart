import 'package:flutter/material.dart';
import 'package:jujunmunawar_2306148_4/Widget/quest_widgets.dart';
import 'widget/header_widget.dart';
import 'widget/chip_widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Guild',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Adventure Guild",
            style: TextStyle(
              fontWeight: .bold,
              color: const Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: Colors.purpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.all(12),
          child: Column(
            children: [
              HeaderWidget(),
              SizedBox(height: 12,),
              Row(
                spacing: 10,
                children: [
                  ChipWidgets(color: Colors.red, label: "HP", icon: Icons.favorite, value: 100),
                  ChipWidgets(color: Colors.blue, label: "MP", icon: Icons.flash_on, value: 50),
                  ChipWidgets(color: Colors.green, label: "EXP", icon: Icons.star, value: 2000),
                ],
              ),
              Text("Quest List "),
              QuestWidget()
            ],
          ),
          ),
      ),
    );
  }
}