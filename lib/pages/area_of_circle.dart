import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  double result = 0;

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 217, 162),
      appBar: AppBar(title: const Text('Area of Circle'), centerTitle: true),
      body: Form(
        key: globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: radiusController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Radius'),
                  validator: (value) {
                    if (value == null || double.tryParse(value) == null) {
                      return 'Please enter a radius';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    if (globalKey.currentState!.validate()) {
                      final radius = double.parse(radiusController.text.trim());
                      setState(() {
                        result = 3.14 * radius * radius;
                      });
                    }
                  },
                  child: const Text('Calculate'),
                ),
                Text('Result: $result'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
