import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TaskScreen extends StatelessWidget {
  static TaskScreen builder(BuildContext context,GoRouterState state)=>TaskScreen();

  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<IconData> icons = [
      Icons.school,
      Icons.favorite_outlined,
      Icons.school,
      Icons.school,
      Icons.favorite_outlined,

    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text("Add New Task", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Task Title"),
            SizedBox(height: 8),
            TextFormField(
              decoration: InputDecoration(
                fillColor: Colors.teal.shade50.withOpacity(0.5),
                filled: true,
                hintText: "Task title",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal, width: 1),
                ),
              ),
            ),
SizedBox(height: 12,),
            Row(
              children: [
                Text("Category"),
                // Solution: Use Wrap instead of ListView
                Wrap(
                  spacing: 8.0, // horizontal spacing between items
                  children: icons.map((icon) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(40),
                      ),

                      child: Icon(icon))).toList(),
                ),
              ],
            ),
            SizedBox(height: 16,),
            Row(children: [

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Date"),
                    SizedBox(width: 12,),

                    TextFormField(
                      decoration: InputDecoration(
                        fillColor: Colors.teal.shade50.withOpacity(0.5),
                        filled: true,
                        hintText: "Date",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.teal, width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.teal, width: 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Time"),
                    SizedBox(width: 8,),

                    TextFormField(
                  decoration: InputDecoration(
                    fillColor: Colors.teal.shade50.withOpacity(0.5),
                    filled: true,
                    hintText: "Time",
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.teal, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.teal, width: 1),
                    ),
                  ),

                    )
                  ],
                ),
              )
            ],),
Text("Notes"),
            TextFormField(
              maxLines: 5,
              decoration: InputDecoration(
                fillColor: Colors.teal.shade50.withOpacity(0.5),
                filled: true,
                hintText: "Notes",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal, width: 1),
                ),
              ),

            ),
            SizedBox(height: 20,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,

                  ),
                  onPressed: (){}, child: Text("Save",style: TextStyle(color: Colors.white,),)),
            )
          ],
        ),
      ),
    );
  }
}