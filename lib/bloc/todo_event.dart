part of 'todo_bloc.dart';

class TodoEvent extends Equatable {
  const TodoEvent();
  @override
  List<Object?> get props => [];
}

class LoadTask extends TodoEvent {}

class AddTask extends TodoEvent {
  final TodoModel model;
  AddTask(this.model);
  @override
  List<Object?> get props => [model];
}

class DeleteTask extends TodoEvent {
  final String id;
  const DeleteTask(this.id);
  @override
  List<Object?> get props => [id];
}
