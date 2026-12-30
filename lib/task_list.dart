import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list_app/models/task.dart';
import 'package:to_do_list_app/providers/task_provider.dart';
import 'package:to_do_list_app/task_dialog.dart';

class TaskList extends StatefulWidget {
  const TaskList({super.key});

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  void _createTask(){
    showModalBottomSheet(
      isScrollControlled: true,
      context: context, 
      builder: (context){
        return Padding(
          padding:  EdgeInsets.only( 
            bottom: MediaQuery.of(context).viewInsets.bottom, ),
          child: const TaskDialog(),
        );
      }
      );

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des tâches"),

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createTask,
        child: const Icon(Icons.add)
        ) ,
      body:Consumer<TaskProvider>(builder: (context, value, child) {
        return  Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              right: 16.0,
              top: 16,
              bottom: 16,
              ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Checkbox.adaptive(
                  value: value.checkBoxState, 
                  tristate: true,
                  onChanged:(completed){
                    value.toggleAllCompleted(completed ?? false);
                  },
                  ),
                  ToggleButtons(
                    onPressed: (index) {
                      final newState = switch (index) {
                        0 =>DisplayState.all,
                        1 => DisplayState.active,
                        _=> DisplayState.completed,
                      };
                       value.updateDisplayState(newState);
                    },
                    borderRadius: 
                    const BorderRadius.all(Radius.circular(8)),
                    selectedColor: Colors.white,
                    fillColor: Colors.black,
                    textStyle: const TextStyle(fontSize: 12),
                    constraints: const BoxConstraints(
                      minHeight: 40.0,
                      minWidth: 90,
                    ),
                    
                  isSelected:[
                    value.displayState == DisplayState.all,
                    value.displayState == DisplayState.active  ,
                    value.displayState == DisplayState.completed ,
                  ],
                  children:[
                      Text("Tout(${value.allTaskCount})"),
                      Text("Active (${value.activeCount})"),
                      Text("Terminé (${value.completedCount})")
                      ], 
                  )
            
              ],
            ),
          ),
          Expanded(child: ListView.separated(
            itemCount: value.tasks.length,
            separatorBuilder: (context, index) {
              return  Divider(height: 1, color:  Colors.grey[300]);
            },

            itemBuilder: (context,index){
              var task = value.tasks[index];
              return Dismissible(
                key: ValueKey(task.id),
                onDismissed:(direction) {
                  final provider = Provider.of<TaskProvider>(context,listen:false);
                  provider.deleteTask(task);
                } ,
                background: Container(
                  alignment: Alignment.center,
                  color: Colors.redAccent,
                  child: Text("Supprimer" ,style: TextStyle(color:  Colors.white70),),
                ) ,
                child: TaskItem(task: task));
            },

            ),

            )
        ],
      ) ;
        
      },)
    );
  }
}

class TaskItem extends StatelessWidget {
  final Task task ; 
  const TaskItem({super.key,required this.task});
  Widget _getCheckBox(){
    if (!task.completed) {

       return Container(
              width: 25,
              height: 25,
              decoration:BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.grey[400]!,
                  width: 1.9,
                )
              ) ,
            );
    }
    return  Container(
              width: 25,
              height: 25,
              decoration:BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green
              ) ,
              child: Icon(Icons.check,size:16, color: Colors.white),
            );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          GestureDetector(
            onTap:(){
              var provider = Provider.of<TaskProvider>(context,listen:false);
              provider.toggleTask(task);

            } ,
            child: _getCheckBox()
          ),

          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,decoration: task.completed ? TextDecoration.lineThrough :null, color: task.completed ? Colors.grey : null, )),
                Text(task.description,style: TextStyle(color: Colors.grey[600],decoration: task.completed ? TextDecoration.lineThrough :null ,)),
              ],
            ),
          ),
          IconButton(onPressed:(){
                showModalBottomSheet(

                 isScrollControlled: true,
                 context: context, 
                 builder: (context){
                  return Padding(
                  padding:  EdgeInsets.only( 

                  bottom: MediaQuery.of(context).viewInsets.bottom, ),
                  child:  TaskDialog(task: task,),
                );
              }
            );


          },
         icon: const Icon(Icons.edit))
        ],
      
       
      ),
    );
  }
}