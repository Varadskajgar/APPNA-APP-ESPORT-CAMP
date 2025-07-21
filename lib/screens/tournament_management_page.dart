import 'package:flutter/material.dart';
import '../api_service.dart';

class TournamentManagementPage extends StatefulWidget {
  const TournamentManagementPage({super.key});

  @override
  State<TournamentManagementPage> createState() => _TournamentManagementPageState();
}

class _TournamentManagementPageState extends State<TournamentManagementPage> {
  final ApiService api = ApiService();
  late Future<List<dynamic>> tournamentsFuture;

  @override
  void initState() {
    super.initState();
    tournamentsFuture = api.getTournaments();
  }

  void _refresh() {
    setState(() {
      tournamentsFuture = api.getTournaments();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181A20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232A3A),
        title: const Text('Tournament Management', style: TextStyle(color: Colors.white)),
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
            label: const Text('Add Tournament', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<dynamic>>(
          future: tournamentsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'No tournaments found',
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
              );
            }
            final tournaments = snapshot.data!;
            return ListView.builder(
              itemCount: tournaments.length,
              itemBuilder: (context, index) {
                final data = tournaments[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: const Color(0xFF232A3A),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.withOpacity(0.2),
                      child: const Icon(Icons.emoji_events, color: Colors.blue),
                    ),
                    title: Text(
                      data['title'] ?? 'No Title',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.monetization_on, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text('Prize: ${data['prize'] ?? 'N/A'}', style: const TextStyle(color: Colors.white70)),
                            const SizedBox(width: 16),
                            const Icon(Icons.people, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text('Max: ${data['maxParticipants'] ?? 'N/A'}', style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                        if (data['mode'] != null) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.sports_esports, color: Colors.white70, size: 16),
                              const SizedBox(width: 4),
                              Text('Mode: ${data['mode']}', style: const TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ],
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
                          onPressed: () => _showAddEditDialog(context, tournament: data),
                          tooltip: 'Edit Tournament',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _showDeleteDialog(context, data['_id']),
                          tooltip: 'Delete Tournament',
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

  void _showAddEditDialog(BuildContext context, {Map<String, dynamic>? tournament}) {
    final isEditing = tournament != null;
    final titleController = TextEditingController(text: tournament?['title'] ?? '');
    final prizeController = TextEditingController(text: tournament?['prize'] ?? '');
    final maxParticipantsController = TextEditingController(text: tournament?['maxParticipants']?.toString() ?? '100');
    final modeController = TextEditingController(text: tournament?['mode'] ?? '');
    final statusController = TextEditingController(text: tournament?['status'] ?? 'upcoming');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEditing ? 'Edit Tournament' : 'Add Tournament',
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Tournament Title',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: prizeController,
                decoration: const InputDecoration(
                  labelText: 'Prize Pool',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: maxParticipantsController,
                decoration: const InputDecoration(
                  labelText: 'Max Participants',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: modeController,
                decoration: const InputDecoration(
                  labelText: 'Game Mode',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: statusController,
                decoration: const InputDecoration(
                  labelText: 'Status (upcoming, live, completed)',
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
              final tournamentData = {
                'title': titleController.text,
                'prize': prizeController.text,
                'maxParticipants': int.tryParse(maxParticipantsController.text) ?? 100,
                'mode': modeController.text,
                'status': statusController.text,
              };
              try {
                if (isEditing) {
                  await api.updateTournament(tournament['_id'], tournamentData);
                } else {
                  await api.createTournament(tournamentData);
                }
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isEditing ? 'Tournament updated!' : 'Tournament added!'),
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

  void _showDeleteDialog(BuildContext context, String tournamentId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Tournament', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to delete this tournament? This action cannot be undone.',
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
                await api.deleteTournament(tournamentId);
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Tournament deleted!'),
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