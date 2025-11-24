part of 'todo_bloc.dart';

class TodoState extends Equatable {
  const TodoState();
  @override
  List<Object?> get props => [];
}

class LoadingTask extends TodoState {}

class LoadedTask extends TodoState {
  final List<TodoModel> model;
  const LoadedTask({required this.model});

  LoadedTask copyWith({List<TodoModel>? model}) {
    return LoadedTask(model: model ?? this.model);
  }

  @override
  List<Object?> get props => [model];
}

class ErrorOnLoadingTask extends TodoState {
  final String? errorMessage;
  const ErrorOnLoadingTask({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}
