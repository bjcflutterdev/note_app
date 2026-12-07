import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:note_app/features/auth/presentation/pages/login_page.dart';
import 'package:note_app/features/notes/presentation/providers/password_provider.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_button.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';

import 'package:note_app/features/notes/presentation/widgets/custom_textfield.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final formkey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final nameCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    nameCtrl.dispose();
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
              Image.asset('assets/images/userlogin.jpg'),

              CustomText(fontsize: 25, text: ' Create Account'),
              CustomText(text: ' Signup to get Started'),

              SizedBox(height: MediaQuery.of(context).size.height * 00.0),

              CustomText(text: 'Name'),
              CustomTextfield(
                controller: nameCtrl,
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
                validate: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return 'please enter your name';
                  }
                  if (RegExp(r'^[a-zA-Z]+$').hasMatch(p0.trim())) {
                    return 'Name can contain only characters';
                  }
                  return null;
                },
                keyboardType: TextInputType.name,
              ),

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

              SizedBox(height: 25),

              CustomButton(
                borderRaduis: 12,
                textColor: Colors.white,
                backgroundColor: Colors.blue,
                height: 60,
                text: 'Create Account',
                onTap: () {
                  if (formkey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: CustomText(text: 'sign up successfully'),
                      ),
                    );
                  }
                },
              ),

              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(child: Divider()),
                  CustomText(text: 'Or sign up with'),
                  Expanded(child: Divider()),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      debugPrint('click facebook');
                    },
                    child: Image.asset('assets/images/facebook.png', width: 40),
                  ),
                  SizedBox(width: 20),
                  InkWell(
                    onTap: () {
                      debugPrint('click google');
                    },

                    child: Image.asset('assets/images/google.png', width: 55),
                  ),
                ],
              ),

              SizedBox(height: 10),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 100),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Already have an Account ?',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextSpan(
                          text: ' Login',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
