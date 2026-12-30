

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list_app/providers/task_provider.dart';
import 'package:to_do_list_app/models/task.dart';

class TaskDialog extends StatefulWidget {
  final Task? task;
  const TaskDialog({super.key,this.task  });

  @override
  State<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<TaskDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    _titleController.text = widget.task?.title ?? "";
    _descriptionController.text= widget.task?.description?? "";
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

    void _saveTask(){
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final provider = Provider.of<TaskProvider>(context,listen:false);
    if (widget.task==null) {
          provider.addTask(_titleController.text, _descriptionController.text);

      
    }else{
          provider.updateTask(
            widget.task!.id, _titleController.text, _descriptionController.text);


    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior:  SnackBarBehavior.floating,
      backgroundColor: Colors.green,
      content: Text("La tâche à bien été ajouté ", style:  TextStyle(color:Colors.white),),
      duration: Duration(seconds: 2),


    ));
    Navigator.of(context).pop();

  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column( 
          
          mainAxisSize:MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10)
                
              ),
            ),
            const SizedBox(height: 16),
            Text("Nouvelle tâche",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500
            
            ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: "Titre de la tâche",
                border: OutlineInputBorder()
              ),
              validator:  (value){
                if (value == null || value.isEmpty) {
                  return " Veuillez saisir un titre ";
                }
                return null;
              },
            ),
            
            SizedBox(height: 16,),
            TextFormField(
              controller: _descriptionController,
              minLines: 2,
              maxLines: null,
              decoration: InputDecoration(
                hintText: "Description",
                 border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16,),
            Row(
              children: [
                Expanded(
                  child: TextButton(onPressed: (){
                    Navigator.of(context).pop();
                  },
                  style: TextButton.styleFrom(
                    shape : RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(24) ,
                      side: BorderSide(color: Colors.deepPurple)
                    )
                  ),
                  child: Text("Annuler"),
                  
                  ),
                ),
                SizedBox(width: 16,),
                Expanded(
                  child: TextButton(onPressed:_saveTask,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.deepPurple ,
                    foregroundColor: Colors.white,
                    shape : RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(24) ,
                    )
                  ),
                  child: Text("Enregister"),
                  
                  ),
                ),
              ],
            )
          ],
          ),
      ),
    );
  }
}