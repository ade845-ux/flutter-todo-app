import 'package:flutter/material.dart';
import 'package:to_do_list_app/models/task.dart';

enum DisplayState{
   all,
   active,
  completed,

}
 
class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [
    Task(id: 1, title: "task1", description: "description"),
    Task(id: 2, title: "task2", description: "description2")
  ];

  DisplayState _displayState = DisplayState.all;
  
  DisplayState get displayState =>_displayState;

  List<Task> get tasks {
    return switch(_displayState){
      DisplayState.active =>_tasks.where((t) => !t.completed ).toList(),
      DisplayState.completed => _tasks.where((t)=> t.completed).toList(),
      _=>_tasks
    };

  }

  
  int get allTaskCount => _tasks.length;
  int get activeCount => _tasks.where((t)=> !t.completed).length;
  int get completedCount => _tasks.where((t)=>t.completed).length;


  bool? get checkBoxState{
    bool  hasCompleted =_tasks.any((t)=>t.completed);
    bool  hasUncompleted =_tasks.any((t)=>!t.completed);
    if (hasCompleted && hasUncompleted ) {
      return null;
    } else if (hasCompleted){
      return true;
    }else{
      return false;
    }
  }

  void addTask(String title,String description ){
    int taskId = DateTime.now().microsecondsSinceEpoch;
    
    var task = Task(
      id: taskId, 
      title: title, 
      description: description,
      );
      _tasks.add(task);
      notifyListeners();


  }

  
  void updateTask(int taskId,String title,String description){
    var task = _tasks.where((t)=> t.id == taskId).first;
    task.title = title;
    task.description = description;
    notifyListeners();

  }
  

  void deleteTask(Task task){
    _tasks.remove(task);
    notifyListeners();

  }

  void toggleTask(Task task){
    task.completed =!task.completed;
    notifyListeners();

  }

  void toggleAllCompleted(bool completed){
  for (var task in _tasks) {
    task.completed = completed;
  }
  notifyListeners();
}
void updateDisplayState(DisplayState State){
  _displayState = State;
  notifyListeners();
}
}

