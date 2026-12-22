import 'package:material_ui/material_ui.dart';

import 'package:classwork_app/models/student_details.dart';

class OutputPage extends StatelessWidget {
  const OutputPage({super.key, required this.student});

  final StudentDetails student;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Output')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('First Name: ${student.firstName}'),
            const SizedBox(height: 8),
            Text('Last Name: ${student.lastName}'),
            const SizedBox(height: 8),
            Text('Gender: ${student.gender}'),
            const SizedBox(height: 8),
            Text('Department: ${student.department}'),
          ],
        ),
      ),
    );
  }
}
