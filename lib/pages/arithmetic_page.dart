import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';

import '../models/arithmetic_model.dart';


import '../widgets/my_button_widget.dart';

import '../widgets/my_textformfield_widget.dart';

class Arithmetic extends StatefulWidget {

  const Arithmetic({super.key});

  @override

  State<Arithmetic> createState() => _ArithmeticState();

}

class _ArithmeticState extends State<Arithmetic> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ArithmeticModel arithmeticModel = ArithmeticModel();

  final TextEditingController firstNumberController = TextEditingController();

  final TextEditingController secondNumberController = TextEditingController();

  String result = '';

  void calculate(String operation) {

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {

      result = arithmeticModel.calculate(

        firstInput: firstNumberController.text,

        secondInput: secondNumberController.text,

        operation: operation,

      );

    });

  }

  String? _validateNumber(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter a number.';

    }

    if (double.tryParse(value) == null) {

      return 'Please enter a valid number.';

    }

    return null;

  }

  @override

  void dispose() {

    firstNumberController.dispose();

    secondNumberController.dispose();

    super.dispose();

  }

  Widget _operationButton(String label, String operation) {

    return MyButtonWidget(

      buttonText: label,

      height: 64,

      backgroundColor: const Color.fromARGB(255, 96, 84, 112),

      onPressed: () => calculate(operation),

    );

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Arithmetic operations'),

        centerTitle: true,

      ),

      body: AppBackground(

        child: SafeArea(

          top: false,

          child: SingleChildScrollView(

            padding: const EdgeInsets.fromLTRB(14, 14, 14, 28),

            child: Form(

              key: _formKey,

              child: Column(

                children: [

                  MyTextFormFieldWidget(

                    controller: firstNumberController,

                    labelText: 'Enter first number',

                    hintText: 'For example, 12 or 3.5',

                    signed: true,

                    validator: _validateNumber,

                  ),

                  const SizedBox(height: 14),

                  MyTextFormFieldWidget(

                    controller: secondNumberController,

                    labelText: 'Enter second number',

                    hintText: 'For example, 12 or 3.5',

                    signed: true,

                    validator: _validateNumber,

                  ),

                  const SizedBox(height: 10),

                  _operationButton('Add', '+'),

                  const SizedBox(height: 22),

                  _operationButton('Subtract', '-'),

                  const SizedBox(height: 22),

                  _operationButton('Multiply', '*'),

                  const SizedBox(height: 22),

                  _operationButton('Divide', '/'),

                  const SizedBox(height: 25),

                  ResultPanel(text: result),

                ],

              ),

            ),

          ),

        ),

      ),

    );

  }

}
  