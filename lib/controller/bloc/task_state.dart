part of 'task_bloc.dart';

@immutable
sealed class TaskState extends Equatable {
  List<TaskModel> taskList;
  TaskState({required this.taskList});
  @override
  List<Object> get props => [taskList];
}

final class TaskInitial extends TaskState {
  TaskInitial() : super(taskList: []);
}

final class TaskUpdate extends TaskState {
  TaskUpdate({required super.taskList});
}
