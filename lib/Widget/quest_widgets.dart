import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  const QuestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){

      },

      borderRadius: BorderRadius.circular(16),
      child:  Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.purpleAccent.withAlpha(40),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.purpleAccent.withAlpha(70)),
          boxShadow: [

            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 8,
              offset: const Offset(0, 4)
            )

          ]
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                borderRadius: BorderRadius.circular(12)
              ) ,
              child: Icon(Icons.task_alt , color: Colors.amber,),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment:  .start,
                children: [
                  Text("Memburu Sucubus"),
                  SizedBox(height: 2,),
                  Text("Reward : Speell Mantra Legendary")
                ],
              ),

            )
          ],
        ),
      ),

    );
  }
}