import 'package:flutter/material.dart';
import 'models.dart';

/// Tasks Feature Screen
class TasksScreen extends StatelessWidget {
  final List<Task> tasks;
  final Function(Task) onAdd;
  final Function(String) onDelete, onToggle;

  const TasksScreen({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📋 My Tasks'),
        centerTitle: true,
        elevation: 8,
        shadowColor: const Color(0xFF9D84B7),
      ),
      body: tasks.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.task_alt, size: 100, color: Colors.grey[200]),
                const SizedBox(height: 24),
                const Text('No tasks yet', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 8),
                Text('Tap the + button to create your first task', style: TextStyle(fontSize: 14, color: Colors.grey[400])),
              ]),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (c, i) {
                final task = tasks[i];
                return AnimatedOpacity(
                  opacity: 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Card(
                    elevation: 4,
                    shadowColor: const Color(0xFF9D84B7).withValues(alpha: 0.3),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.white, Colors.grey[50] ?? Colors.white],
                        ),
                      ),
                      child: ListTile(
                        leading: GestureDetector(
                          onTap: () => onToggle(task.id),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: task.isCompleted ? const Color(0xFF9D84B7) : Colors.grey[200],
                            ),
                            child: Center(
                              child: Icon(
                                task.isCompleted ? Icons.check : Icons.radio_button_unchecked,
                                color: task.isCompleted ? Colors.white : Colors.grey[400],
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                            color: task.isCompleted ? Colors.grey[400] : Colors.black,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            Text(
                              task.description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.calendar_today, size: 12, color: const Color(0xFF9D84B7)),
                                const SizedBox(width: 4),
                                Text(
                                  '${task.dueDate.toString().split(' ')[0]} • ${task.dueTime.format(c)}',
                                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.close, color: Colors.red, size: 22),
                          onPressed: () => onDelete(task.id),
                          splashRadius: 24,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        elevation: 8,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    showDialog(context: context, builder: (c) => AddTaskDialog(onAdd: onAdd));
  }
}

class AddTaskDialog extends StatefulWidget {
  final Function(Task) onAdd;

  const AddTaskDialog({super.key, required this.onAdd});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.grey[50] ?? Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('➕ Add New Task', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF9D84B7))),
                const SizedBox(height: 24),
                TextField(
                  controller: _titleCtrl,
                  decoration: InputDecoration(
                    labelText: 'Task Title',
                    labelStyle: const TextStyle(color: Color(0xFF9D84B7)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9D84B7), width: 2),
                    ),
                    prefixIcon: const Icon(Icons.title, color: Color(0xFF9D84B7)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _descCtrl,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: const TextStyle(color: Color(0xFF9D84B7)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9D84B7), width: 2),
                    ),
                    prefixIcon: const Icon(Icons.description, color: Color(0xFF9D84B7)),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.calendar_today, color: Color(0xFF9D84B7)),
                  title: const Text('Due Date', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(_date.toString().split(' ')[0], style: const TextStyle(color: Color(0xFF9D84B7))),
                  onTap: () async {
                    final d = await showDatePicker(context: context, initialDate: _date, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                    if (d != null) setState(() => _date = d);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.access_time, color: Color(0xFF9D84B7)),
                  title: const Text('Due Time', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(_time.format(context), style: const TextStyle(color: Color(0xFF9D84B7))),
                  onTap: () async {
                    final t = await showTimePicker(context: context, initialTime: _time);
                    if (t != null) setState(() => _time = t);
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Cancel', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_titleCtrl.text.isNotEmpty) {
                            widget.onAdd(Task(
                              id: DateTime.now().toString(),
                              title: _titleCtrl.text,
                              description: _descCtrl.text,
                              dueDate: _date,
                              dueTime: _time,
                            ));
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9D84B7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Add Task', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }
}
