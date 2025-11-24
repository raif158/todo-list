import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todo_list/model/todo_model.dart';

class TodoFireBaseProvider {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;
  Stream<List<TodoModel>> getTaskList() {
    return _fireStore.collection('task').snapshots().map((snapshot) {
      return snapshot.docs
          .map((docs) => TodoModel.fromMap(docs.data(), docs.id))
          .toList();
    });
  }

  Future<void> addTask(TodoModel model) async {
    await _fireStore.collection('task').add(model.toMap());
  }

  Future<void> deleteTask(String id) async {
    await _fireStore.collection('task').doc(id).delete();
  }
}
