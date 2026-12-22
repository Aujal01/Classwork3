import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<String> students = ['John Doe', 'Ram Sharma', 'Hari Poudel'];

  void _deleteStudent(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Do you want to delete ${students[index]}?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                students.removeAt(index);
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 217, 162),
      appBar: AppBar(title: const Text('Student Details'), centerTitle: true),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(students[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              _deleteStudent(index);
            },
          ),
        ),
      ),
    );
  }
}
