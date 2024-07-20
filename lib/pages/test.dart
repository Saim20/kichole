import 'package:flutter/material.dart';
import 'package:kichole/pages/forgot.dart';

class TestPageView extends StatefulWidget {
  const TestPageView({super.key});

  static const routeName = '/test';

  @override
  State<TestPageView> createState() => _TestPageViewState();
}

class _TestPageViewState extends State<TestPageView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ForgotPasswordView(),
    );
  }
}
