
import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_tile.dart';
import '../app_theme.dart';

import 'student_details_page.dart';
import 'arithmetic_page.dart';
import 'circle_area_page.dart';
import 'simple_interest_page.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Second App'),
      ),

      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [

              // Student Details
              CalculatorTile(
                icon: Icons.person_outline,
                title: 'Student Details',
                description: 'Enter and view student information',
                backgroundColor:
                    const Color.fromARGB(255, 112, 103, 92),
                onPressed: () => _openPage(
                  context,
                  const StudentDetails(),
                ),
              ),

              const SizedBox(height: 16),

              // Arithmetic
              CalculatorTile(
                icon: Icons.calculate_outlined,
                title: 'Arithmetic',
                description: 'Add, subtract, multiply, or divide',
                backgroundColor:
                    const Color.fromARGB(255, 113, 109, 105),
                onPressed: () => _openPage(
                  context,
                  const Arithmetic(),
                ),
              ),

              const SizedBox(height: 16),

              // Simple Interest
              CalculatorTile(
                icon: Icons.percent,
                title: 'Simple interest',
                description:
                    'Calculate interest from amount, rate, and time',
                backgroundColor:
                    const Color.fromARGB(255, 98, 91, 83),
                onPressed: () => _openPage(
                  context,
                  const SimpleInterest(),
                ),
              ),

              const SizedBox(height: 16),

              // Area of a Circle
              CalculatorTile(
                icon: Icons.circle_outlined,
                title: 'Area of a circle',
                description:
                    'Find the area using the circle’s radius',
                backgroundColor:
                    const Color.fromARGB(255, 112, 103, 92),
                onPressed: () => _openPage(
                  context,
                  const CircleArea(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
