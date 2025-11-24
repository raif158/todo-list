import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/model/todo_model.dart';

import '../bloc/todo_bloc.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TodoListScreen();
  }
}

class _TodoListScreen extends State<TodoListScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _clearControllers() {
    _titleController.clear();
    _descriptionController.clear();
  }

  void _addTaskAndCloseDialog() {
    if (_titleController.text.trim().isNotEmpty) {
      final task = TodoModel(
        description: _descriptionController.text.trim(),
        title: _titleController.text.trim(),
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      );
      context.read<TodoBloc>().add(AddTask(task));
      _clearControllers();
      Navigator.pop(context);
    }
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade200,
          title: Text(
            'Add Task',
            style: TextStyle(fontSize: 13),
            textAlign: TextAlign.center,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(hintText: 'Title'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(hintText: 'Description'),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _addTaskAndCloseDialog,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                      ),
                      child: Text(
                        'Save',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        _clearControllers();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Task List',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black54,
      ),
      body: BlocListener<TodoBloc, TodoState>(
        listener: (context, state) {
          if (state is LoadedTask) {
            _clearControllers();
          }
        },
        child: BlocBuilder<TodoBloc, TodoState>(
          buildWhen: (p, c) {
            if (p is LoadedTask && c is LoadedTask) {
              return p.model.length != c.model.length;
            }
            return true;
          },
          builder: (context, state) {
            if (state is LoadingTask) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LoadedTask) {
              final tasks = state.model;

              return Container(
                color: Colors.black54,
                child: tasks.isEmpty
                    ? Center(
                        child: Text(
                          'No tasks yet!\nAdd a new task to get started.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return Dismissible(
                            key: Key(task.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                            onDismissed: (direction) {
                              context.read<TodoBloc>().add(DeleteTask(task.id));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${task.title} deleted'),
                                ),
                              );
                            },
                            child: Card(
                              color: Colors.black,
                              margin: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: ListTile(
                                title: Row(
                                  children: [
                                    Icon(
                                      Icons.task,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 9),
                                    Text(
                                      task.title,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        color: Colors.white70,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text('Description'),
                                      content: Text(
                                        task.description.isEmpty
                                            ? 'No description provided'
                                            : task.description,
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: Text('OK'),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
              );
            } else if (state is ErrorOnLoadingTask) {
              return Center(child: Text(state.errorMessage.toString()));
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: SizedBox(
          width: 90,
          child: FloatingActionButton(
            backgroundColor: Colors.grey.shade200,
            onPressed: _showAddTaskDialog,
            child: Text(
              textAlign: TextAlign.center,
              'Add task',
              style: TextStyle(color: Colors.black, fontSize: 15),
            ),
          ),
        ),
      ),
    );
  }
}
