import 'package:flutter/material.dart';

class Task {
  final String id;
  String title, description;
  DateTime dueDate;
  TimeOfDay dueTime;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.dueTime,
    this.isCompleted = false,
  });
}

class Note {
  final String id;
  String title, content;
  Color color;
  DateTime createdDate;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.color,
    required this.createdDate,
  });
}

class Event {
  final String id;
  String title, description;
  DateTime dateTime;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
  });
}

