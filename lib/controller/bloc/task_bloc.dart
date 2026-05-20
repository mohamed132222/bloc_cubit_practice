import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_todo_app/models/task_model.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<TaskAddEvent>(_addTask);
    on<TaskRemoveEvent>((event, emit) {
      List<TaskModel> newTaskList = state.taskList
          .where((task) => task.id != event.id)
          .toList();
      emit(TaskUpdate(taskList: newTaskList));
    });
    on<TaskToggleEvent>((event, emit) {
      List<TaskModel> newTaskList = state.taskList.map((task) {
        return task.id == event.id
            ? task.copyWith(isCompleted: !task.isCompleted)
            : task;
      }).toList();
      emit(TaskUpdate(taskList: newTaskList));
    });
  }

  FutureOr<void> _addTask(TaskAddEvent event, Emitter<TaskState> emit) {
    TaskModel newTask = TaskModel(
      id: Uuid().v4(),
      title: event.title,
      isCompleted: false,
    );
    // List<TaskModel> newTaskList = List.from(state.taskList)..add(newTask);
    emit(TaskUpdate(taskList: [...state.taskList, newTask]));
  }
}
