import 'package:flutter/material.dart';
import 'models.dart';

/// Schedule Feature Screen

class ScheduleScreen extends StatefulWidget {
  final List<Event> events;
  final Function(Event) onAdd;
  final Function(String) onDelete;

  const ScheduleScreen({super.key, required this.events, required this.onAdd, required this.onDelete});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> with SingleTickerProviderStateMixin {
  late TabController _tc;

  @override
  void initState() {
    super.initState();
    _tc = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = widget.events.where((e) => e.dateTime.year == now.year && e.dateTime.month == now.month && e.dateTime.day == now.day).toList();
    final upcoming = widget.events.where((e) => e.dateTime.isAfter(now)).toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('📅 Schedule'),
        centerTitle: true,
        elevation: 8,
        shadowColor: const Color(0xFF9D84B7),
        bottom: TabBar(
          controller: _tc,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white.withValues(alpha: 0.2),
          ),
          tabs: const [
            Tab(text: '📍 Today', icon: Icon(Icons.today)),
            Tab(text: '🔮 Upcoming', icon: Icon(Icons.event)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tc,
        children: [
          today.isEmpty 
              ? const _EmptyState(icon: Icons.calendar_today, text: 'No events today', subtext: 'Create one to get started!') 
              : _EventList(events: today, onDelete: widget.onDelete),
          upcoming.isEmpty 
              ? const _EmptyState(icon: Icons.event, text: 'No upcoming events', subtext: 'Plan your future!') 
              : _EventList(events: upcoming, onDelete: widget.onDelete),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEventDialog(context),
        elevation: 8,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  void _showAddEventDialog(BuildContext context) {
    showDialog(context: context, builder: (c) => AddEventDialog(onAdd: widget.onAdd));
  }
}

class _EventList extends StatelessWidget {
  final List<Event> events;
  final Function(String) onDelete;

  const _EventList({required this.events, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: events.length,
      itemBuilder: (c, i) {
        final e = events[i];
        final hour = e.dateTime.hour;
        final isUpcoming = hour < 12;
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
                  colors: [
                    Colors.white,
                    Colors.grey[50] ?? Colors.white,
                  ],
                ),
              ),
              child: ListTile(
                leading: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF9D84B7).withValues(alpha: 0.3),
                        const Color(0xFF9D84B7).withValues(alpha: 0.1),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.event, color: Color(0xFF9D84B7), size: 24),
                  ),
                ),
                title: Text(
                  e.title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      e.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 12, color: const Color(0xFF9D84B7)),
                        const SizedBox(width: 4),
                        Text(
                          '${e.dateTime.toString().split(' ')[0]} • ${e.dateTime.hour}:${e.dateTime.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red, size: 22),
                  onPressed: () => onDelete(e.id),
                  splashRadius: 24,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AddEventDialog extends StatefulWidget {
  final Function(Event) onAdd;

  const AddEventDialog({super.key, required this.onAdd});

  @override
  State<AddEventDialog> createState() => _AddEventDialogState();
}

class _AddEventDialogState extends State<AddEventDialog> {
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
                const Text('📅 Add Event', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF9D84B7))),
                const SizedBox(height: 24),
                TextField(
                  controller: _titleCtrl,
                  decoration: InputDecoration(
                    labelText: 'Event Title',
                    labelStyle: const TextStyle(color: Color(0xFF9D84B7)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9D84B7), width: 2),
                    ),
                    prefixIcon: const Icon(Icons.event, color: Color(0xFF9D84B7)),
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
                    prefixIcon: const Icon(Icons.notes, color: Color(0xFF9D84B7)),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.calendar_today, color: Color(0xFF9D84B7)),
                  title: const Text('Date', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(_date.toString().split(' ')[0], style: const TextStyle(color: Color(0xFF9D84B7))),
                  onTap: () async {
                    final d = await showDatePicker(context: context, initialDate: _date, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                    if (d != null) setState(() => _date = d);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.access_time, color: Color(0xFF9D84B7)),
                  title: const Text('Time', style: TextStyle(fontWeight: FontWeight.w600)),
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
                            widget.onAdd(Event(
                              id: DateTime.now().toString(),
                              title: _titleCtrl.text,
                              description: _descCtrl.text,
                              dateTime: DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute),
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
                        child: const Text('Add Event', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;
  final String subtext;

  const _EmptyState({required this.icon, required this.text, required this.subtext});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 100, color: Colors.grey[200]),
        const SizedBox(height: 24),
        Text(text, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 8),
        Text(subtext, style: TextStyle(fontSize: 14, color: Colors.grey[400])),
      ]),
    );
  }
}
