import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';

/// A reusable full-width button for calculator actions.

class MyButtonWidget extends StatelessWidget {

  const MyButtonWidget({

    super.key,

    required this.buttonText,

    required this.onPressed,

    this.height = 60,

    this.backgroundColor = AppColors.button,

  });

  final String buttonText;

  final VoidCallback onPressed;

  final double height;

  final Color backgroundColor;

  @override

  Widget build(BuildContext context) {

    return SizedBox(

      width: double.infinity,

      height: height,

      child: ElevatedButton(

        onPressed: onPressed,

        style: ElevatedButton.styleFrom(

          backgroundColor: backgroundColor,

          foregroundColor: AppColors.buttonText,

        ),

        child: Text(buttonText),

      ),

    );

  }

}
 