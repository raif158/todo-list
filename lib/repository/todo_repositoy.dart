import 'package:todo_list/data/todo_FireBase_Provider.dart';
import 'package:todo_list/model/todo_model.dart';

class TodoRepository {
  final TodoFireBaseProvider _provider;
  TodoRepository(this._provider);
  Stream<List<TodoModel>> getTask() => _provider.getTaskList();
  Future<void> addTask(TodoModel model) => _provider.addTask(model);
  Future<void> deleteTask(String id) => _provider.deleteTask(id);
}
