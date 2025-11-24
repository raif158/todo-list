class TodoModel {
  final String id;
  final String title;
  final String description;
  TodoModel({required this.description, required this.title, required this.id});

  factory TodoModel.fromMap(Map<String, dynamic> data, String id) {
    return TodoModel(
      description: data['description'],
      title: data['title'],
      id: id,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'description': description};
  }
}
