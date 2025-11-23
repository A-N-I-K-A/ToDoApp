import 'package:hive_flutter/hive_flutter.dart';

class ToDoDatabase {
  List toDoList = [];
  final _myBox = Hive.box('myBox');

  void createInitiateDatabase() {
    toDoList = [
      ["Learn Flutter", false],
      ["Learn Java", false],
    ];
  }

  void loadData() {
    //works as a key value pair
    toDoList = _myBox.get("TODOLIST");
  }

  void updateDatabase() {
    //update when the todolist is changed
    _myBox.put("TODOLIST", toDoList);
  }
}
