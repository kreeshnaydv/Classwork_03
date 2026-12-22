import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';

/// A reusable numeric form field for calculator inputs.

class MyTextFormFieldWidget extends StatelessWidget {

  const MyTextFormFieldWidget({

    super.key,

    required this.controller,

    required this.labelText,

    this.hintText,

    this.signed = false,

    this.validator,

  });

  final TextEditingController controller;

  final String labelText;

  final String? hintText;

  final bool signed;

  final String? Function(String?)? validator;

  @override

  Widget build(BuildContext context) {

    return TextFormField(

      controller: controller,

      keyboardType: TextInputType.numberWithOptions(

        decimal: true,

        signed: signed,

      ),

      validator: validator,

      style: const TextStyle(fontSize: 20, color: AppColors.text),

      decoration: InputDecoration(

        labelText: labelText,

        hintText: hintText,

        focusedErrorBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(12),

          borderSide: const BorderSide(color: AppColors.error, width: 2),

        ),

      ),

    );

  }

}
 