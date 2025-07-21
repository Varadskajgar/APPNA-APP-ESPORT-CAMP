import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminManagementScreen extends StatefulWidget {
  const AdminManagementScreen({super.key});

  @override
  State<AdminManagementScreen> createState() => _AdminManagementScreenState();
}

class _AdminManagementScreenState extends State<AdminManagementScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _addAdmin() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _error = 'Enter a valid email');
      return;
    }
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final doc = FirebaseFirestore.instance.collection('admins').doc(email);
      final exists = (await doc.get()).exists;
      if (exists) {
        setState(() => _error = 'Admin already exists');
      } else {
        await doc.set({'email': email});
        _emailController.clear();
      }
    } catch (e) {
      setState(() => _error = 'Failed to add admin: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _removeAdmin(String email) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      await FirebaseFirestore.instance.collection('admins').doc(email).delete();
    } catch (e) {
      setState(() => _error = 'Failed to remove admin: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181E2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF181E2A),
        elevation: 0,
        title: const Text('Admin Management', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFF232A3A),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _emailController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Add admin email',
                          labelStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                        ),
                        enabled: !_isLoading,
                        onSubmitted: (_) => _addAdmin(),
                      ),
                    ),
                    IconButton(
                      icon: _isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF7B61FF)),
                            )
                          : const Icon(Icons.add, color: Color(0xFF7B61FF)),
                      onPressed: _isLoading ? null : _addAdmin,
                    ),
                  ],
                ),
              ),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_error!, style: const TextStyle(color: Colors.redAccent)),
              ),
            const SizedBox(height: 24),
            const Text('Current Admins', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('admins').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Color(0xFF7B61FF)));
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: \\${snapshot.error}', style: const TextStyle(color: Colors.redAccent)));
                  }
                  final docs = snapshot.data?.docs ?? [];
                  if (docs.isEmpty) {
                    return const Center(child: Text('No admins found.', style: TextStyle(color: Colors.white70)));
                  }
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, i) {
                      final email = docs[i].id;
                      return Card(
                        color: const Color(0xFF232A3A),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: const Icon(Icons.email, color: Color(0xFF7B61FF)),
                          title: Text(email, style: const TextStyle(color: Colors.white)),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: _isLoading
                                ? null
                                : () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        backgroundColor: const Color(0xFF232A3A),
                                        title: const Text('Remove Admin', style: TextStyle(color: Colors.white)),
                                        content: Text('Are you sure you want to remove \\$email?', style: const TextStyle(color: Colors.white70)),
                                        actions: [
                                          TextButton(
                                            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                                            onPressed: () => Navigator.pop(context, false),
                                          ),
                                          TextButton(
                                            child: const Text('Remove', style: TextStyle(color: Colors.redAccent)),
                                            onPressed: () => Navigator.pop(context, true),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirm == true) {
                                      _removeAdmin(email);
                                    }
                                  },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
} 