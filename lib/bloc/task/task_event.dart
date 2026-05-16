abstract class TaskEvent {}

class FetchTaskEvent extends TaskEvent {
  final String token;

  FetchTaskEvent(this.token);
}

class AddTaskEvent extends TaskEvent {

  final String title;
  final String description;
  final String date;
  final String category;

  AddTaskEvent({
    required this.title,
    required this.description,
    required this.date,
    required this.category,
  });
}