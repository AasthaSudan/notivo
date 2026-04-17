import 'package:flutter/material.dart';
import 'models.dart';

/// Notes Feature Screen

const List<Color> noteColors = [
  Color(0xFFFFF59D),
  Color(0xFFFF9E64),
  Color(0xFFFF6B9D),
  Color(0xFFC9ABFF),
  Color(0xFFA1D8FF),
  Color(0xFF80D8FF),
];

class NotesScreen extends StatelessWidget {
  final List<Note> notes;
  final Function(Note) onAdd, onUpdate;
  final Function(String) onDelete;

  const NotesScreen({
    super.key,
    required this.notes,
    required this.onAdd,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Notes'), centerTitle: true, elevation: 0),
      body: notes.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.note, size: 80, color: Colors.grey[300]),
                const SizedBox(height: 16),
                const Text('No notes yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: notes.length,
              itemBuilder: (c, i) {
                final n = notes[i];
                return GestureDetector(
                  onTap: () => _showEditNoteDialog(context, n),
                  child: Container(
                    decoration: BoxDecoration(color: n.color, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4)]),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text(n.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis)),
                            GestureDetector(onTap: () => onDelete(n.id), child: const Icon(Icons.close, size: 18)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Expanded(child: Text(n.content, style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis, maxLines: 5)),
                        const SizedBox(height: 8),
                        Text(n.createdDate.toString().split(' ')[0], style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddNoteDialog(context), child: const Icon(Icons.add)),
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    showDialog(context: context, builder: (c) => AddNoteDialog(onAdd: onAdd));
  }

  void _showEditNoteDialog(BuildContext context, Note note) {
    showDialog(context: context, builder: (c) => EditNoteDialog(note: note, onUpdate: onUpdate));
  }
}

class AddNoteDialog extends StatefulWidget {
  final Function(Note) onAdd;

  const AddNoteDialog({super.key, required this.onAdd});

  @override
  State<AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<AddNoteDialog> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  Color _color = noteColors[0];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Note'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: _contentCtrl, decoration: const InputDecoration(labelText: 'Content', border: OutlineInputBorder()), maxLines: 5),
            const SizedBox(height: 12),
            const Text('Color:'),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: noteColors.map((c) => GestureDetector(onTap: () => setState(() => _color = c), child: Container(width: 50, height: 50, decoration: BoxDecoration(color: c, border: Border.all(color: _color == c ? Colors.black : Colors.transparent, width: 3), borderRadius: BorderRadius.circular(8))))).toList()),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (_titleCtrl.text.isNotEmpty) {
              widget.onAdd(Note(
                id: DateTime.now().toString(),
                title: _titleCtrl.text,
                content: _contentCtrl.text,
                color: _color,
                createdDate: DateTime.now(),
              ));
              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }
}

class EditNoteDialog extends StatefulWidget {
  final Note note;
  final Function(Note) onUpdate;

  const EditNoteDialog({super.key, required this.note, required this.onUpdate});

  @override
  State<EditNoteDialog> createState() => _EditNoteDialogState();
}

class _EditNoteDialogState extends State<EditNoteDialog> {
  late TextEditingController _titleCtrl;
  late TextEditingController _contentCtrl;
  late Color _color;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.note.title);
    _contentCtrl = TextEditingController(text: widget.note.content);
    _color = widget.note.color;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Note'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: _contentCtrl, decoration: const InputDecoration(labelText: 'Content', border: OutlineInputBorder()), maxLines: 5),
            const SizedBox(height: 12),
            const Text('Color:'),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: noteColors.map((c) => GestureDetector(onTap: () => setState(() => _color = c), child: Container(width: 50, height: 50, decoration: BoxDecoration(color: c, border: Border.all(color: _color == c ? Colors.black : Colors.transparent, width: 3), borderRadius: BorderRadius.circular(8))))).toList()),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            widget.onUpdate(Note(
              id: widget.note.id,
              title: _titleCtrl.text,
              content: _contentCtrl.text,
              color: _color,
              createdDate: widget.note.createdDate,
            ));
            Navigator.pop(context);
          },
          child: const Text('Update'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }
}

