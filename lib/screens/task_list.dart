import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager/screens/add_card.dart';
import 'package:taskmanager/screens/add_task.dart';

import '../bloc/task/task_bloc.dart';
import '../bloc/task/task_event.dart';
import '../bloc/task/task_state.dart';
import '../repository/task_repository.dart';

class TaskListScreen extends StatefulWidget {
  final String token;

  const TaskListScreen({super.key, required this.token});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TaskBloc(TaskRepository())..add(FetchTaskEvent(widget.token)),

      child: Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Tasks",style: TextStyle(color: Colors.white),)),

        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton(
              child: const Icon(Icons.add),

              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddTaskScreen()),
                );

                context.read<TaskBloc>().add(FetchTaskEvent(widget.token));
              },
            );
          },
        ),

        body: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            if (state is TaskLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TaskLoaded) {
              return ListView.builder(
                itemCount: state.tasks.length,

                itemBuilder: (context, index) {
                  return TaskCard(task: state.tasks[index]);
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
