import 'package:material_ui/material_ui.dart';

/// Shared colors keep all calculator pages consistent.

class AppColors {

  static const Color background = Color.fromARGB(255, 108, 102, 80);

  static const Color backgroundTop = Color.fromARGB(255, 122, 117, 96);

  static const Color accent = Color.fromARGB(255, 112, 101, 126);

  static const Color button = accent;

  static const Color buttonText = Color.fromARGB(255, 173, 167, 167);

  static const Color arithmeticButton = Color.fromARGB(255, 87, 82, 94);

  static const Color interestButton = Color.fromARGB(255, 125, 133, 132);

  static const Color circleButton = Color.fromARGB(255, 2, 13, 24);

  static const Color dashboardButton = Color.fromARGB(255, 73, 64, 53);

  static const Color error = Color.fromARGB(255, 159, 89, 86);

  static const Color text = Color.fromARGB(255, 102, 33, 137);

  static const Color appBar = Color.fromARGB(255, 131, 120, 120);

}
 
 class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: child,
    );
  }
}

class ResultPanel extends StatelessWidget {
  final String text;

  const ResultPanel({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 30, 27, 34),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text.isEmpty ? 'Result will appear here' : text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 165, 163, 163),
        ),
      ),
    );
  }
}