import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager/model/task_model.dart';
import '../../repository/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository taskRepository;

  TaskBloc(this.taskRepository) : super(TaskInitial()) {
    on<FetchTaskEvent>((event, emit) async {
      emit(TaskLoading());

      try {
        final response = await taskRepository.getTasks(event.token);

        List data = response['data'];

        List<TaskModel> tasks = data.map((e) => TaskModel.fromJson(e)).toList();

        emit(TaskLoaded(tasks));
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });

    on<AddTaskEvent>((event, emit) async {
      emit(TaskLoading());

      try {
        await taskRepository.addTask(
          title: event.title,
          description: event.description,
          date: event.date,
          category: event.category,
        );

        emit(TaskAdded());
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });
  }
}
