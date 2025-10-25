import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app_riverpod/data/task.dart';
import 'package:intl/intl.dart';
import '../widgets/display_list_data.dart';

class TodoHomePage extends StatelessWidget {
  static TodoHomePage builder(BuildContext context,GoRouterState state)=>TodoHomePage();
  const TodoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('hh:mm a').format(DateTime.now());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Text("data"),
            Column(
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  color: const Color(0xFF6A1B9B),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "15 October 2025",
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "My Todo List",
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Text("data"),
              ],
            ),

            Positioned(
              top: 170, // controls overlap distance
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DisplayListData(
                    isCompleted: true,
                    tasks: [
                      Task(
                        isCompleted: false,
                        icons: Icons.school,
                        title: "Task",
                        time: time,
                      ),

                      Task(
                        isCompleted: false,
                        icons: Icons.school,
                        title: "Task",
                        time: time,
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Text(
                    "Completed",
                    style: GoogleFonts.nunito(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),

                  DisplayListData(
                    text: "Data",
                    isCompleted: false,
                    tasks: [
                      Task(
                        isCompleted: false,
                        icons: Icons.school,
                        title: "Task",
                        time: time,
                      ),
                      Task(
                        isCompleted: false,
                        icons: Icons.school,
                        title: "Task",
                        time: time,
                      ),
                    ],
                  ),

                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6A1B9A),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Add New Task",
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
