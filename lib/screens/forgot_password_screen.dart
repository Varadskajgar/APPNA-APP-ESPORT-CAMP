import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  String? _message;

  void _handleSend() async {
    setState(() {
      _isLoading = true;
      _message = null;
    });
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _message = 'A password reset email has been sent.';
      _isLoading = false;
    });
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181E2A),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Forgot Password?', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              TextField(
                controller: _emailController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF232A3A),
                  hintText: 'Email address',
                  hintStyle: const TextStyle(color: Color(0xFF7B849C)),
                  prefixIcon: const Icon(Icons.mail, color: Color(0xFF7B849C)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7B61FF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _isLoading ? null : _handleSend,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Send', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),
              if (_message != null)
                Text(_message!, style: const TextStyle(color: Color(0xFF7B61FF))),
              TextButton(
                onPressed: _goToLogin,
                child: const Text('Back to login', style: TextStyle(color: Color(0xFF7B61FF))),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 