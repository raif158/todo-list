import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/model/todo_model.dart';
import 'package:todo_list/repository/todo_repositoy.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;
  TodoBloc(this.repository) : super(const TodoState()) {
    on<LoadTask>(_onLoadTask);
    on<AddTask>(_onAddTask);
    on<DeleteTask>(_onDeleteTask);
  }
  Future<void> _onLoadTask(LoadTask event, Emitter<TodoState> emit) async {
    emit(LoadingTask());
    try {
      await emit.forEach<List<TodoModel>>(
        repository.getTask(),
        onData: (taskList) => LoadedTask(model: taskList),
      );
    } catch (e) {
      emit(ErrorOnLoadingTask(errorMessage: e.toString()));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TodoState> emit) async {
    try {
      await repository.addTask(event.model);
      add(LoadTask());
    } catch (e) {
      emit(ErrorOnLoadingTask(errorMessage: e.toString()));
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TodoState> emit) async {
    try {
      await repository.deleteTask(event.id);
      add(LoadTask());
    } catch (e) {
      emit(ErrorOnLoadingTask(errorMessage: e.toString()));
    }
  }
}
