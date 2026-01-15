import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/logic/add_todo_model.dart';

class AddtodoCubit extends Cubit<List<AddTodoModel>> {

  AddtodoCubit():super([]);

  void addtodo(String name){
    final todo = AddTodoModel(name:name,now:DateTime.now());
 

 emit([...state,todo]);
  }

void removeTodo(int index) {
  final newList = List<AddTodoModel>.from(state);
  newList.removeAt(index);
  emit(newList);
}

}