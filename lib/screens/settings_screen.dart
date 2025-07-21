import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _ffUidController = TextEditingController();
  String? _profilePicUrl;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final user = Provider.of<UserRoleProvider>(context, listen: false).currentUser;
    if (user != null) {
      final docRef = Provider.of<UserRoleProvider>(context, listen: false).usersCollection.doc(user.uid);
      final docSnap = await docRef.get();
      if (docSnap.exists) {
        final data = docSnap.data() as Map<String, dynamic>;
        setState(() {
          _nameController.text = data['name'] ?? 'Mapple';
          _usernameController.text = data['username'] ?? 'mapple123';
          _ffUidController.text = data['ffUid'] ?? '123456789';
          _profilePicUrl = data['profilePicUrl'];
        });
      } else {
        // If no document exists, set default values
        setState(() {
          _nameController.text = 'Mapple';
          _usernameController.text = 'mapple123';
          _ffUidController.text = '123456789';
          _profilePicUrl = null;
        });
      }
    }
  }

  Future<void> _saveProfile() async {
    setState(() => _isSaving = true);
    final user = Provider.of<UserRoleProvider>(context, listen: false).currentUser;
    if (user != null) {
      await Provider.of<UserRoleProvider>(context, listen: false).usersCollection.doc(user.uid).set({
        'name': _nameController.text,
        'username': _usernameController.text,
        'ffUid': _ffUidController.text,
        'profilePicUrl': _profilePicUrl,
      }, SetOptions(merge: true));
    }
    setState(() => _isSaving = false);
  }

  Future<void> _pickProfilePic() async {
    // TODO: Implement image picker and upload to Firebase Storage
  }

  @override
  Widget build(BuildContext context) {
    final userRoleProvider = Provider.of<UserRoleProvider>(context);
    final isDark = userRoleProvider.themeMode == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: isDark ? const Color(0xFF181A20) : Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
        titleTextStyle: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      backgroundColor: isDark ? const Color(0xFF181A20) : Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 56,
                  backgroundColor: Colors.white,
                  backgroundImage: _profilePicUrl != null ? NetworkImage(_profilePicUrl!) : null,
                  child: _profilePicUrl == null ? Icon(Icons.person, color: Color(0xFF7B61FF), size: 56) : null,
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: _pickProfilePic,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.edit, size: 18, color: Color(0xFF7B61FF)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildTextField('Name', _nameController, onChanged: (_) => _saveProfile()),
          const SizedBox(height: 16),
          _buildTextField('Username', _usernameController, onChanged: (_) => _saveProfile()),
          const SizedBox(height: 16),
          _buildTextField('Free Fire UID', _ffUidController, keyboardType: TextInputType.number, onChanged: (_) => _saveProfile()),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: isDark ? Colors.white : Colors.black),
                  const SizedBox(width: 8),
                  Text(isDark ? 'Dark Mode' : 'Light Mode', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                ],
              ),
              Switch(
                value: isDark,
                onChanged: (val) {
                  userRoleProvider.setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
                },
                activeColor: const Color(0xFF7B61FF),
              ),
            ],
          ),
          if (_isSaving)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {TextInputType? keyboardType, void Function(String)? onChanged}) {
    final isDark = Provider.of<UserRoleProvider>(context, listen: false).themeMode == ThemeMode.dark;
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDark ? Colors.white : Colors.black),
        filled: true,
        fillColor: isDark ? const Color(0xFF232A3A) : const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: onChanged,
    );
  }
} 