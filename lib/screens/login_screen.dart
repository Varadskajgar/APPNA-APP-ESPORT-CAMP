import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _isLoading = false;
  String? _error;

  void _handleLogin() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Replace with actual authentication logic (e.g., backend API call)
      // For now, we'll simulate a successful login
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      await Provider.of<UserRoleProvider>(context, listen: false).checkAdmin();
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      setState(() {
        _error = 'Authentication failed. Please try again.';
      });
    }

    setState(() {
      _isLoading = false;
    });
  }

  void _goToRegister() {
    Navigator.pushNamed(context, '/register');
  }

  void _goToForgotPassword() {
    Navigator.pushNamed(context, '/forgot-password');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0d0d0d) : Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Sign In',
                style: TextStyle(
                  color: Color(0xFF7B61FF),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _emailController,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isDark ? const Color(0xFF232A3A) : const Color(0xFFF5F5F5),
                  hintText: 'Email address',
                  hintStyle: TextStyle(color: isDark ? const Color(0xFF7B849C) : Colors.grey),
                  prefixIcon: Icon(Icons.mail, color: isDark ? const Color(0xFF7B849C) : Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: !_showPassword,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isDark ? const Color(0xFF232A3A) : const Color(0xFFF5F5F5),
                  hintText: 'Password',
                  hintStyle: TextStyle(color: isDark ? const Color(0xFF7B849C) : Colors.grey),
                  prefixIcon: Icon(Icons.lock, color: isDark ? const Color(0xFF7B849C) : Colors.grey),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showPassword ? Icons.visibility_off : Icons.visibility,
                      color: isDark ? const Color(0xFF7B849C) : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: Colors.redAccent)),
              ],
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
                  onPressed: _isLoading ? null : _handleLogin,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Sign in', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _goToRegister,
                    child: Text('Create account', style: TextStyle(color: isDark ? const Color(0xFF7B61FF) : Colors.blue)),
                  ),
                  TextButton(
                    onPressed: _goToForgotPassword,
                    child: Text('Forgot password?', style: TextStyle(color: isDark ? const Color(0xFF7B61FF) : Colors.blue)),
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