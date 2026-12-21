import 'package:material_ui/material_ui.dart';

import '../../models/student.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<Student> _students = [
    Student(name: 'Ankit Gautam', rollNo: 1, course: 'BCA'),
    Student(name: 'Anup Thapa', rollNo: 2, course: 'BSc CSIT'),
    Student(name: 'Binayak Rijal', rollNo: 3, course: 'BIT'),
    Student(name: 'Hari Adhikari', rollNo: 4, course: 'BSc IT'),
  ];

  Future<void> _confirmDelete(int index) async {
    final student = _students[index];

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Are you sure you want to delete ${student.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _students.removeAt(index));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${student.name} deleted')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_students.isEmpty) {
      return const Center(child: Text('No students found'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _students.length,
      itemBuilder: (context, index) {
        final s = _students[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(s.rollNo.toString())),
            title: Text(s.name),
            subtitle: Text(s.course),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _confirmDelete(index),
            ),
          ),
        );
      },
    );
  }
}
