import 'package:bloc/bloc.dart';
import 'package:bloc_todo_app/models/task_model.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());
  void addTask(String title) {
    TaskModel newTask = TaskModel(
      id: Uuid().v4(),
      title: title,
      isCompleted: false,
    );

    List<TaskModel> newTaskList = List.from(state.taskList)..add(newTask);
    emit(TaskUpdate(taskList: newTaskList));
  }

  void removeTask(String id) {
    List<TaskModel> newTaskList = state.taskList
        .where((task) => task.id != id)
        .toList();
    emit(TaskUpdate(taskList: newTaskList));
  }

  void toggleTask(String id) {
    List<TaskModel> newTaskList = state.taskList.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }
      return task;
    }).toList();
    emit(TaskUpdate(taskList: newTaskList));
  }
}
