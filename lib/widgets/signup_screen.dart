import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://laba12diyana.requestcatcher.com/",
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  bool isValidEmail(String value) {
    return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(value);
  }

  Future<void> submitSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await _dio.post(
        "/signup",
        data: {
          "name": _nameCtrl.text,
          "email": _emailCtrl.text,
          "password": _passCtrl.text,
        },
      );

      _showMessage(
        title: "Sign up success",
        message: "Data sent to server",
      );
    } catch (e) {
      _showMessage(
        title: "Error",
        message: "Failed to send data",
      );
    }
  }

  void _showMessage({required String title, required String message}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Center(
                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                      width: 200,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Center(
                    child: Text(
                      "Sign up",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text("Name:"),
                  const SizedBox(height: 4),
                  TextFormField(
                    controller: _nameCtrl,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Name is required" : null,
                  ),

                  const SizedBox(height: 16),

                  const Text("Email:"),
                  const SizedBox(height: 4),
                  TextFormField(
                    controller: _emailCtrl,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Email is required";
                      if (!isValidEmail(v)) return "Invalid email";
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  const Text("Password:"),
                  const SizedBox(height: 4),
                  TextFormField(
                    obscureText: true,
                    controller: _passCtrl,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Password is required";
                      }
                      if (v.length < 7) {
                        return "Password must be at least 7 characters";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: submitSignUp,
                      child: const Text("Sign up"),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Back"),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
