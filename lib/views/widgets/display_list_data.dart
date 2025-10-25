import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app_riverpod/views/widgets/task_details.dart';
import '../../data/task.dart';

class DisplayListData extends StatelessWidget {

  DisplayListData({super.key, this.text, required this.tasks, required this.isCompleted});
  final String? text;
final List<Task> tasks;
  bool isCompleted=false;

  @override
  Widget build(BuildContext context) {
    final height=isCompleted?MediaQuery.of(context).size.height*0.25:MediaQuery.of(context).size.height*0.3;
    final errorMessage=isCompleted?"There is no completed Task Yet":"There is No task todo";
    return  Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.purple.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child:tasks.isEmpty?Center(

        child: Text(errorMessage,style: GoogleFonts.nunito(
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),),
      ) :SingleChildScrollView(
        child: InkWell(
          onTap: (){

            showModalBottomSheet(

                context: context, builder: (context){
              return SizedBox(
                  width: double.infinity,
                  child: TaskDetails());
            });
          },
          child: ListView.separated(

            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task=tasks[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color:Colors.purple.shade50,
                        ),
                        child: Icon(task.icons)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title.toString()),
                        Text(task.time.toString()),



                      ],

                    ),
                    Checkbox(value: isCompleted, onChanged: (v){})
                  ],
                )

              );
            }, separatorBuilder: (BuildContext context, int index) {


              return Divider(thickness: 0.5,color: Colors.black,);
          },
          ),
        ),
      ),
    );
  }
}