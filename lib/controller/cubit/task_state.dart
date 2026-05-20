part of 'task_cubit.dart';

@immutable
sealed class TaskState {
  final List<TaskModel> taskList;
  TaskState({required this.taskList});
}

final class TaskInitial extends TaskState {
  TaskInitial() : super(taskList: []);
}

final class TaskUpdate extends TaskState {
  TaskUpdate({required super.taskList});
}
