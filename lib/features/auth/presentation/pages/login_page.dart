import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:note_app/features/auth/presentation/pages/signup_page.dart';
import 'package:note_app/features/navbar/navbar_page.dart';

import 'package:note_app/features/notes/presentation/providers/password_provider.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_button.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text_button.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_textfield.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final formkey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isVisible = ref.watch(passwordProvider);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formkey,
          child: ListView(
            children: [
              Image.asset('assets/images/login.png'),

              CustomText(fontsize: 25, text: ' Login'),
              CustomText(text: ' Login to get Started'),

              SizedBox(height: MediaQuery.of(context).size.height * 00.0),

              CustomText(text: 'Email Address'),
              CustomTextfield(
                controller: emailCtrl,
                labelText: 'Enter email...',
                prefixIcon: Icon(Icons.email),
                validate: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return 'please enter your email';
                  }

                  if (!RegExp(r'^[\w-]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(p0)) {
                    return 'please enter a valid email address';
                  }

                  return null;
                },

                keyboardType: TextInputType.emailAddress,
              ),

              CustomText(text: 'Password'),
              CustomTextfield(
                obscureText: isVisible,
                controller: passwordCtrl,
                labelText: 'Enter Password...',
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    debugPrint('Eye button clicked');
                    ref.read(passwordProvider.notifier).vissiblePassword();
                  },
                  icon: Icon(
                    isVisible ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
                validate: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return 'please enter your Password';
                  }

                  if (p0.length < 10) {
                    return 'password must be at lest 10 characters';
                  }

                  return null;
                },

                keyboardType: TextInputType.visiblePassword,
              ),

              Align(
                alignment: AlignmentGeometry.centerEnd,
                child: TextButton(
                  onPressed: () {},
                  child: CustomText(
                    color: Colors.blue,
                    text: 'forgot password?',
                  ),
                ),
              ),

              CustomButton(
                borderRaduis: 12,
                textColor: Colors.white,
                backgroundColor: Colors.blue,
                height: 60,
                text: 'Login',
                onTap: () {
                  if (formkey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: CustomText(text: 'Login successfully')),
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => NavbarPage()),
                    );
                  }
                },
              ),

              SizedBox(height: 25),

              CustomTextButton(
                text: 'Create Account',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignupPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
