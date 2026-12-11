import 'package:flutter/material.dart';
import '../app.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool agreed = false;

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Simple checks before creating the account
  void signup() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      showMessage('Please fill in all fields');
    } else if (passwordController.text != confirmController.text) {
      showMessage('Passwords do not match');
    } else if (!agreed) {
      showMessage('Please accept the Terms & Privacy Policy');
    } else {
      Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Image.asset('assets/images/logo.png', width: 48),
              const SizedBox(height: 24),
              const Text(
                'Create Account',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Set up your clinical workspace to manage appointments, records, and patient notes.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 32),

              CustomTextField(
                label: 'Full Name',
                hint: 'Dr. Jordan Patel',
                icon: Icons.person_outline,
                controller: nameController,
              ),
              CustomTextField(
                label: 'Email Address',
                hint: 'jordan.patel@clinic.org',
                icon: Icons.email_outlined,
                controller: emailController,
              ),
              CustomTextField(
                label: 'Password',
                hint: 'Create a strong password',
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
              ),
              CustomTextField(
                label: 'Confirm Password',
                hint: 'Re-enter your password',
                icon: Icons.lock_outline,
                controller: confirmController,
                isPassword: true,
              ),

              // Terms checkbox
              Row(
                children: [
                  Checkbox(
                    value: agreed,
                    activeColor: primaryColor,
                    onChanged: (value) => setState(() => agreed = value!),
                  ),
                  const Text('I agree to the '),
                  const Text('Terms', style: TextStyle(color: primaryColor)),
                  const Text(' & '),
                  const Text('Privacy Policy',
                      style: TextStyle(color: primaryColor)),
                ],
              ),
              const SizedBox(height: 16),

              CustomButton(text: 'Create Account', onPressed: signup),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),

              // Link back to login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? '),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                          color: primaryColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
