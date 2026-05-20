import 'package:bloc_todo_app/controller/bloc/task_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key, required this.title});

  final String title;
  final TextEditingController _textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskBloc(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,

          title: Text(title),
        ),
        body: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _textEditingController,
                    decoration: InputDecoration(
                      hintText: "task",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TaskBloc>().add(
                        TaskAddEvent(_textEditingController.text),
                      );
                      _textEditingController.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(MediaQuery.of(context).size.width, 30),
                    ),
                    child: Text("Add"),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.taskList.length,
                      itemBuilder: (context, index) => ListTile(
                        title: Text(state.taskList[index].title),
                        leading: Checkbox(
                          value: state.taskList[index].isCompleted,
                          onChanged: (id) {
                            context.read<TaskBloc>().add(
                              TaskToggleEvent(state.taskList[index].id),
                            );
                          },
                        ),
                        trailing: IconButton(
                          onPressed: () => context.read<TaskBloc>().add(
                            TaskRemoveEvent(state.taskList[index].id),
                          ),
                          icon: Icon(Icons.delete),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
