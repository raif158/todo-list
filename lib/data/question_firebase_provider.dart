import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quiz_app/model/Question_model.dart';

class QuestionFireBaseProvider {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Stream<List<QuestionModel>> getTaskList() {
    return _firestore.collection('question').snapshots().map((snapshot) {
      return snapshot.docs
          .map((docs) => QuestionModel.fromMap(docs.data(), docs.id))
          .toList();
    });
  }
}
