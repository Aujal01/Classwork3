import 'package:material_ui/material_ui.dart';
import 'package:classwork_app/models/arithmetic_model.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String result = '0';
  final _globalKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;
    final arithmetic = ArithmeticModel(
      first: double.parse(firstController.text.trim()),
      second: double.parse(secondController.text.trim()),
    );
    final answer = arithmetic.calculate(operator);
    setState(() {
      result = answer == null ? 'Cannot divide by zero' : answer.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 217, 162),
      appBar: AppBar(title: const Text('Arithmetic'), centerTitle: true),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _numberField(firstController, 'First Number'),
                _numberField(secondController, 'Second Number'),
                _operationButton('Addition', '+'),
                _operationButton('Subtraction', '-'),
                _operationButton('Multiplication', '*'),
                _operationButton('Division', '/'),
                Text(
                  'Result: $result',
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

  Widget _operationButton(String label, String operator) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => calculate(operator),
        child: Text(label),
      ),
    );
  }
}
