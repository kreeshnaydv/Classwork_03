import 'dart:math' as math;

/// Contains calculator rules and input validation, separate from the widgets.

class CalculatorLogic {

  const CalculatorLogic._();

  static String calculateSimpleInterest({

    required String principalInput,

    required String rateInput,

    required String timeInput,

  }) {

    final principal = double.tryParse(principalInput);

    final rate = double.tryParse(rateInput);

    final time = double.tryParse(timeInput);

    if (principal == null || rate == null || time == null) {

      return 'Please enter a number in each box.';

    }

    if (principal < 0 || rate < 0 || time < 0) {

      return 'Please use zero or a positive number.';

    }

    final interest = principal * rate * time / 100;

    return 'Simple interest: ${formatNumber(interest)}';

  }

  static String calculateCircleArea(String radiusInput) {

    final radius = double.tryParse(radiusInput);

    if (radius == null) {

      return 'Please enter a number for the radius.';

    }

    if (radius < 0) {

      return 'Radius cannot be a negative number.';

    }

    return 'Circle area: ${formatNumber(math.pi * radius * radius)}';

  }

  static String formatNumber(double value) {

    if (value == value.roundToDouble()) return value.toStringAsFixed(0);

    return value.toStringAsFixed(2);

  }

}
 