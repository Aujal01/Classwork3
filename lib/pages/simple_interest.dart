import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();
  double result = 0;

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        if (value == null || double.tryParse(value) == null) {
          return 'Please enter a number';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 217, 162),
      appBar: AppBar(title: const Text('Simple Interest'), centerTitle: true),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _numberField(principalController, 'Principal Amount'),
                _numberField(rateController, 'Rate of Interest'),
                _numberField(timeController, 'Time (in years)'),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_globalKey.currentState!.validate()) {
                        final principal = double.parse(
                          principalController.text.trim(),
                        );
                        final rate = double.parse(rateController.text.trim());
                        final time = double.parse(timeController.text.trim());
                        setState(() {
                          result = principal * rate * time / 100;
                        });
                      }
                    },
                    child: const Text('Calculate'),
                  ),
                ),
                Text(
                  'Simple Interest: $result',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
