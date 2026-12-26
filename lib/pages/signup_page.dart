import 'package:caresync/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

import '../app.dart' hide primaryColor;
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
                hint: 'sonam DAI',
                icon: Icons.person_outline,
                controller: nameController,
              ),
              CustomTextField(
                label: 'Email Address',
                hint: 'hamsikkk@clinic.org',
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
                  const Text(
                    'Privacy Policy',
                    style: TextStyle(color: primaryColor),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              CustomButton(text: 'Create Account', onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardPage()));
              }),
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
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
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