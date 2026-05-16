class TaskModel {
  final String title;
  final String description;
  final String date;
  final String status;
  final String category;
  final String image;

  TaskModel({
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.category,
    required this.image,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      date: json['task_date'] ?? "",
      status: json['status'] ?? "",
      category: json['category'] ?? "",
      image: json['image'] ?? "",
    );
  }
}