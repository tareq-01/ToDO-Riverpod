import 'package:flutter/material.dart';

class TaskDetails extends StatelessWidget {
  const TaskDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(children: [

      Center(child: Container(

      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.purple.shade300.withOpacity(0.5),
        borderRadius: BorderRadius.circular(40)
      ),
      child: Icon(Icons.favorite_outlined,color: Colors.amber,size: 20,))),
        SizedBox(height: 16,),
        Text("Go to the gym",style: TextStyle(fontWeight: FontWeight.w600,),),
        SizedBox(height: 10,),
        Text("8:30 PM"),
        SizedBox(height:16,),
        Text("Task to be completed on October,24,2025"),
        SizedBox(height: 16,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(thickness: 2,color: Colors.amber),
        ),
        SizedBox(height: 16,),

        Text("Do it for your health"),


      ]),
    );
  }
}
