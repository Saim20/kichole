// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/result_processor.dart';
import 'package:kichole/helpers/validators.dart';
import 'package:kichole/pages/sign_up.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:kichole/widgets/loading_button.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        children: [
          SvgPicture.asset(
            'assets/icons/kichole.svg',
            height: 250,
          ),

          // Login form
          Form(
            key: formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: emailValidator,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      suffixIcon: IconButton(
                        icon: Icon(obscureText
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            obscureText = !obscureText;
                          });
                        },
                      ),
                      prefixIcon: const Icon(Icons.lock),
                    ),
                    validator: passwordValidator,
                    obscureText: obscureText,
                  ),
                ),
                LoadingButton(
                  child: const Text('Login'),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      String result = await context.read<AuthProvider>().login(
                            emailController.text,
                            passwordController.text,
                          );
                      resultProcessor(
                        result: result,
                        successMessage: 'Welcome back!',
                        context: context,
                      );
                    }
                  },
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Implement forgot password logic
                  },
                  child: const Text('Forgot Password?'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 50,
            ),
            child: Column(
              children: [
                const SizedBox(height: 16),
                // Google sign in button
                LoadingButton(
                  onPressed: () async {
                    String result =
                        await context.read<AuthProvider>().signInWithGoogle();
                    resultProcessor(
                      result: result,
                      successMessage: 'Signed in with Google',
                      context: context,
                    );
                  },
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.white),
                    foregroundColor: WidgetStatePropertyAll(Colors.black),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/icons/google.png',
                        height: 24,
                      ),
                      const SizedBox(width: 16),
                      const Text('Sign in with Google'),
                    ],
                  ),
                ),
                // Forgot password button
                TextButton(
                  onPressed: () {
                    context.push(SignUpView.routeName);
                  },
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
