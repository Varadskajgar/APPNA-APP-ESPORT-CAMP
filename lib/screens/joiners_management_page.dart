import 'package:flutter/material.dart';
import '../api_service.dart';

class JoinersManagementPage extends StatefulWidget {
  const JoinersManagementPage({super.key});

  @override
  State<JoinersManagementPage> createState() => _JoinersManagementPageState();
}

class _JoinersManagementPageState extends State<JoinersManagementPage> {
  final ApiService api = ApiService();
  late Future<List<dynamic>> joinersFuture;

  @override
  void initState() {
    super.initState();
    joinersFuture = api.getJoiners();
  }

  void _refresh() {
    setState(() {
      joinersFuture = api.getJoiners();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181A20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232A3A),
        title: const Text('Joiners Management', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => _showAddEditDialog(context),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text('Add Joiner', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<dynamic>>(
          future: joinersFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'No joiners found',
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
              );
            }
            final joiners = snapshot.data!;
            return ListView.builder(
              itemCount: joiners.length,
              itemBuilder: (context, index) {
                final data = joiners[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: const Color(0xFF232A3A),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange.withOpacity(0.2),
                      child: const Icon(Icons.group, color: Colors.orange),
                    ),
                    title: Text(
                      data['username'] ?? 'No Name',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.emoji_events, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text('Tournament: ${data['tournamentId'] ?? 'N/A'}', style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.games, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text('User: ${data['userId'] ?? 'N/A'}', style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                        if (data['status'] != null) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.circle, color: Colors.white70, size: 12),
                              const SizedBox(width: 4),
                              Text('Status: ${data['status']}', style: const TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ],
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showAddEditDialog(context, joiner: data),
                          tooltip: 'Edit Joiner',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _showDeleteDialog(context, data['_id']),
                          tooltip: 'Delete Joiner',
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showAddEditDialog(BuildContext context, {Map<String, dynamic>? joiner}) {
    final isEditing = joiner != null;
    final usernameController = TextEditingController(text: joiner?['username'] ?? '');
    final tournamentIdController = TextEditingController(text: joiner?['tournamentId'] ?? '');
    final userIdController = TextEditingController(text: joiner?['userId'] ?? '');
    final statusController = TextEditingController(text: joiner?['status'] ?? 'Active');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEditing ? 'Edit Joiner' : 'Add Joiner',
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tournamentIdController,
                decoration: const InputDecoration(
                  labelText: 'Tournament ID',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: userIdController,
                decoration: const InputDecoration(
                  labelText: 'User ID',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: statusController,
                decoration: const InputDecoration(
                  labelText: 'Status (e.g. Active, Inactive, Completed)',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2196F3)),
            onPressed: () async {
              final joinerData = {
                'username': usernameController.text,
                'tournamentId': tournamentIdController.text,
                'userId': userIdController.text,
                'status': statusController.text,
              };
              try {
                if (isEditing) {
                  await api.updateJoiner(joiner['_id'], joinerData);
                } else {
                  await api.createJoiner(joinerData);
                }
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isEditing ? 'Joiner updated!' : 'Joiner added!'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error: ${e.toString()}'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: Text(isEditing ? 'Update' : 'Add'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String joinerId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Joiner', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to delete this joiner? This action cannot be undone.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              try {
                await api.deleteJoiner(joinerId);
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Joiner deleted!'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error: ${e.toString()}'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
} 