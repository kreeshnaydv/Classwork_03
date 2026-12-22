
import '../app_theme.dart';

import '../logic/calculator_logic.dart';

import '../widgets/my_button_widget.dart';

import '../widgets/my_textformfield_widget.dart';

import 'package:material_ui/material_ui.dart';

class CircleArea extends StatefulWidget {

  const CircleArea({super.key});

  @override

  State<CircleArea> createState() => _CircleAreaState();

}

class _CircleAreaState extends State<CircleArea> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController radiusController = TextEditingController();

  String result = '';

  void calculateArea() {

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(

      () => result = CalculatorLogic.calculateCircleArea(radiusController.text),

    );

  }

  String? _validateRadius(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter the radius.';

    }

    final radius = double.tryParse(value);

    if (radius == null) return 'Please enter a valid number.';

    if (radius < 0) return 'Radius cannot be negative.';

    return null;

  }

  @override

  void dispose() {

    radiusController.dispose();

    super.dispose();

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text('Area of a circle')),

      body: AppBackground(

        child: SafeArea(

          top: false,

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(16),

            child: Form(

              key: _formKey,

              child: Column(

                children: [

                  MyTextFormFieldWidget(

                    controller: radiusController,

                    labelText: 'Radius',

                    hintText: 'Enter the distance from center to edge',

                    validator: _validateRadius,

                  ),

                  const SizedBox(height: 22),

                  MyButtonWidget(

                    buttonText: 'Calculate area',

                    backgroundColor: AppColors.circleButton,

                    onPressed: calculateArea,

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
 