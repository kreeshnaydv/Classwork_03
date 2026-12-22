import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';

import '../logic/calculator_logic.dart';


import '../widgets/my_button_widget.dart';

import '../widgets/my_textformfield_widget.dart';

class SimpleInterest extends StatefulWidget {

  const SimpleInterest({super.key});

  @override

  State<SimpleInterest> createState() => _SimpleInterestState();

}

class _SimpleInterestState extends State<SimpleInterest> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController principalController = TextEditingController();

  final TextEditingController rateController = TextEditingController();

  final TextEditingController timeController = TextEditingController();

  String result = '';

  void calculateInterest() {

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {

      result = CalculatorLogic.calculateSimpleInterest(

        principalInput: principalController.text,

        rateInput: rateController.text,

        timeInput: timeController.text,

      );

    });

  }

  String? _validateNonNegativeNumber(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter a number.';

    }

    final number = double.tryParse(value);

    if (number == null) return 'Please enter a valid number.';

    if (number < 0) return 'Please use zero or a positive number.';

    return null;

  }

  @override

  void dispose() {

    principalController.dispose();

    rateController.dispose();

    timeController.dispose();

    super.dispose();

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text('Simple interest')),

      body: AppBackground(

        child: SafeArea(

          top: false,

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(16),

            child: Form(

              key: _formKey,

              child: Column(

                children: [

                  const SizedBox(height: 18),

                  MyTextFormFieldWidget(

                    controller: principalController,

                    labelText: 'Principal amount',

                    hintText: 'The starting amount of money',

                    validator: _validateNonNegativeNumber,

                  ),

                  const SizedBox(height: 16),

                  MyTextFormFieldWidget(

                    controller: rateController,

                    labelText: 'Interest rate (%)',

                    hintText: 'Rate per year, for example 5',

                    validator: _validateNonNegativeNumber,

                  ),

                  const SizedBox(height: 16),

                  MyTextFormFieldWidget(

                    controller: timeController,

                    labelText: 'Time (years)',

                    hintText: 'How many years',

                    validator: _validateNonNegativeNumber,

                  ),

                  const SizedBox(height: 22),

                  MyButtonWidget(

                    buttonText: 'Calculate interest',

                    backgroundColor: AppColors.interestButton,

                    onPressed: calculateInterest,

                  ),

                  const SizedBox(height: 18),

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
 