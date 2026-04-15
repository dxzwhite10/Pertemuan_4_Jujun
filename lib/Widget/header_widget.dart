import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  
  const HeaderWidget({super.key,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color.fromARGB(255, 6, 175, 59), const Color.fromARGB(255, 166, 4, 150)],
          begin: .topStart,
          end: .bottomEnd
        ),
        borderRadius: BorderRadius.circular(16)
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage("https://avatars.githubusercontent.com/u/109644583?v=4"),
              ),
              Positioned(
                //right: 2,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.black,
                  ),
                  child: Text("Level 10",
                  style: TextStyle(
                    color: Colors.amberAccent,
                    fontSize: 15,
                    fontWeight: .bold
                  ),
                  ),
                ),
              )
            ],
          ),
          SizedBox(width: 12,),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text("jujun munawar",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 16
                ),
                ),
                Text("Warrior",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14
                ),
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}