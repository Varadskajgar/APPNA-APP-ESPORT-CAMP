import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  final _nameController = TextEditingController(text: 'Admin');
  final _emailController = TextEditingController(text: 'admin@email.com');
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final userRoleProvider = Provider.of<UserRoleProvider>(context);
    final isDark = userRoleProvider.themeMode == ThemeMode.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF101014) : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF232A3A) : const Color(0xFFF5F5F5),
        elevation: 0,
        title: Text('Admin Settings', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
      ),
      body: Center(
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF232A3A) : const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF7B61FF),
                  child: const Icon(Icons.person, color: Colors.white, size: 40),
                ),
              ),
              const SizedBox(height: 24),
              _buildTextField('Name', _nameController, isDark),
              const SizedBox(height: 16),
              _buildTextField('Email', _emailController, isDark),
              const SizedBox(height: 16),
              _buildTextField('Password', _passwordController, isDark, obscure: true),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Text('Dark Mode', style: TextStyle(color: Color(0xFF7B849C))),
                  const Spacer(),
                  Switch(
                    value: isDark,
                    onChanged: (val) {
                      userRoleProvider.setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
                    },
                    activeColor: const Color(0xFF7B61FF),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7B61FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // TODO: Save admin settings
                  },
                  child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, bool darkMode, {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: TextStyle(color: darkMode ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: darkMode ? const Color(0xFF232A3A) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
} 