
import 'package:material_ui/material_ui.dart';
import 'package:my_second_app/app_theme.dart';
import 'package:my_second_app/widgets/my_button_widget.dart';

class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key});

  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _idNumberController =
    TextEditingController();

  final TextEditingController _gradeController =
    TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _idNumberController.dispose();
    _gradeController.dispose();
    super.dispose();
  }

  // Validate student information
  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please fill this field.';
    }
    return null;
  }

  // Display student information
  void _showStudentDetails() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Student Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailRow(
                label: 'Name',
                value: _nameController.text.trim(),
              ),
              const SizedBox(height: 12),

              _DetailRow(
                label: 'ID Number',
                value: _idNumberController.text.trim(),
              ),
              const SizedBox(height: 12),

              _DetailRow(
                label: 'Grade',
                value: _gradeController.text.trim(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // Reusable text field
  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
  }) {
    return TextFormField(
      controller: controller,
      validator: _required,
      textCapitalization: TextCapitalization.words,
      style: const TextStyle(
        fontSize: 16,
        color: AppColors.text,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
      ),

      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),

                  const Text(
                    'Enter Student Information',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Student name
                  _textField(
                    controller: _nameController,
                    label: 'Student Name',
                    hint: 'Enter your full name',
                  ),

                  const SizedBox(height: 20),

                  // Roll number
                  _textField(
                    controller: _idNumberController,
                    label: 'ID Number',
                    hint: 'Enter your id number',
                  ),

                  const SizedBox(height: 20),

                  // Class
                  _textField(
                    controller: _gradeController,
                    label: 'Grade',
                    hint: 'Enter your class or grade',
                  ),

                  const SizedBox(height: 30),

                  // Submit button
                  MyButtonWidget(
                    buttonText: 'Show Student Details',
                    backgroundColor: AppColors.interestButton,
                    onPressed: _showStudentDetails,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Display individual student information
class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          color: AppColors.text,
          fontSize: 16,
        ),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
