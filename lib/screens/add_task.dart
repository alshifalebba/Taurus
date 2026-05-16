import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/task/task_bloc.dart';
import '../bloc/task/task_event.dart';
import '../bloc/task/task_state.dart';
import '../repository/task_repository.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedDate = "";
  String category = "";

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskBloc(TaskRepository()),

      child: Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.blue,
          title: const Text("Add Task", style: TextStyle(color: Colors.white)),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),

          child: BlocConsumer<TaskBloc, TaskState>(
            listener: (context, state) {
              if (state is TaskAdded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Task Added Successfully")),
                );

                Navigator.pop(context);
              }
            },

            builder: (context, state) {
              return Form(
                key: formKey,

                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextFormField(
                        controller: titleController,

                        decoration: const InputDecoration(
                          labelText: "Task Title",
                          border: OutlineInputBorder(),
                        ),

                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Required";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: descriptionController,

                        decoration: const InputDecoration(
                          labelText: "Task Description",
                          border: OutlineInputBorder(),
                        ),

                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Required";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),
                      ListTile(
                        title: Text(
                          selectedDate.isEmpty ? "Select Date" : selectedDate,
                        ),

                        trailing: const Icon(Icons.calendar_today),
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                            initialDate: DateTime.now(),
                          );

                          if (picked != null) {
                            setState(() {
                              selectedDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(picked);
                            });
                          }
                        },
                      ),

                      SizedBox(height: 10,),

                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Category",
                          border: OutlineInputBorder(),
                        ),

                        onChanged: (value) {
                          category = value;
                        },

                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Required";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 30),

                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<TaskBloc>().add(
                              AddTaskEvent(
                                title: titleController.text,
                                description: descriptionController.text,
                                date: selectedDate,
                                category: category,
                              ),
                            );
                          }
                        },

                        child: const Text("Submit"),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
