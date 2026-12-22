/// Handles arithmetic input validation and calculations for the arithmetic page.
library;

class ArithmeticModel {

  String calculate({

    required String firstInput,

    required String secondInput,

    required String operation,

  }) {

    final first = double.tryParse(firstInput);

    final second = double.tryParse(secondInput);

    if (first == null || second == null) {

      return 'Please enter a number in both boxes.';

    }

    if (operation == '/' && second == 0) {

      return 'Cannot divide by zero';

    }

    final double answer;

    switch (operation) {

      case '+':

        answer = first + second;

        break;

      case '-':

        answer = first - second;

        break;

      case '*':

        answer = first * second;

        break;

      case '/':

        answer = first / second;

        break;

      default:

        return 'Unknown operator';

    }

    return 'Result: ${_formatNumber(answer)}';

  }

  String _formatNumber(double value) {

    if (value == value.roundToDouble()) return value.toStringAsFixed(0);

    return value.toStringAsFixed(2);

  }

}
 