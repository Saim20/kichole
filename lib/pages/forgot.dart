// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kichole/helpers/result_processor.dart';
import 'package:kichole/helpers/validators.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:kichole/widgets/loading_button.dart';
import 'package:provider/provider.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  static const routeName = '/forgot-password';

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        children: [
          SvgPicture.asset(
            'assets/icons/kichole.svg',
            height: 250,
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Please enter your e-mail address associated with the account to get password reset link',
              maxLines: 3,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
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
                LoadingButton(
                  child: const Text('Send reset e-mail'),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      String result = await context
                          .read<AuthProvider>()
                          .sendPasswordResetLink(emailController.text);
                      resultProcessor(
                          result: result,
                          successMessage: 'Reset link sent',
                          context: context);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
