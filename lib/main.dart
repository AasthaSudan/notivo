import 'package:flutter/material.dart';
import 'models.dart';
import 'tasks.dart';
import 'schedule.dart';
import 'notes.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9D84B7)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tabIndex = 0;
  List<Task> tasks = [];
  List<Note> notes = [];
  List<Event> events = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tabIndex,
        children: [
          TasksScreen(tasks: tasks, onAdd: addTask, onDelete: removeTask, onToggle: toggleTask),
          ScheduleScreen(events: events, onAdd: addEvent, onDelete: removeEvent),
          NotesScreen(notes: notes, onAdd: addNote, onDelete: removeNote, onUpdate: updateNote),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        onTap: (i) => setState(() => _tabIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.task_alt), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Schedule'),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
        ],
      ),
    );
  }

  addTask(Task t) => setState(() => tasks.add(t));
  removeTask(String id) => setState(() => tasks.removeWhere((t) => t.id == id));
  toggleTask(String id) => setState(() => tasks.firstWhere((t) => t.id == id).isCompleted ^= true);
  addEvent(Event e) => setState(() => events.add(e));
  removeEvent(String id) => setState(() => events.removeWhere((e) => e.id == id));
  addNote(Note n) => setState(() => notes.add(n));
  removeNote(String id) => setState(() => notes.removeWhere((n) => n.id == id));
  updateNote(Note n) => setState(() {
    final idx = notes.indexWhere((x) => x.id == n.id);
    if (idx != -1) notes[idx] = n;
  });
}

