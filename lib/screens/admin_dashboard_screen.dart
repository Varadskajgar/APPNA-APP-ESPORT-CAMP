import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../api_service.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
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

  void _showTournamentDialog({Map<String, dynamic>? tournament, String? id}) {
    final titleController = TextEditingController(text: tournament?['title'] ?? '');
    final gameTypeController = TextEditingController(text: tournament?['gameType'] ?? '');
    final modeController = TextEditingController(text: tournament?['mode'] ?? '');
    final prizeController = TextEditingController(text: tournament?['prize'] ?? '');
    final maxParticipantsController = TextEditingController(text: tournament?['maxParticipants']?.toString() ?? '100');
    final backgroundImageController = TextEditingController(text: tournament?['backgroundImage'] ?? '');
    final timeLeftController = TextEditingController(text: tournament?['timeLeft'] ?? '');
    String status = tournament?['status'] ?? 'upcoming';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        title: Text(
          id == null ? 'Add Tournament' : 'Edit Tournament',
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: gameTypeController,
                decoration: const InputDecoration(labelText: 'Game Type', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: modeController,
                decoration: const InputDecoration(labelText: 'Mode', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: prizeController,
                decoration: const InputDecoration(labelText: 'Prize', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: maxParticipantsController,
                decoration: const InputDecoration(labelText: 'Max Participants', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: backgroundImageController,
                decoration: const InputDecoration(labelText: 'Background Image URL', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: timeLeftController,
                decoration: const InputDecoration(labelText: 'Time Left', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              DropdownButtonFormField<String>(
                value: status,
                dropdownColor: const Color(0xFF232A3A),
                decoration: const InputDecoration(labelText: 'Status', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                items: const [
                  DropdownMenuItem(value: 'upcoming', child: Text('Upcoming')),
                  DropdownMenuItem(value: 'live', child: Text('Live')),
                  DropdownMenuItem(value: 'completed', child: Text('Completed')),
                ],
                onChanged: (v) => status = v ?? 'upcoming',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.white70)),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7B61FF)),
            onPressed: () async {
              final data = {
                'title': titleController.text.trim(),
                'gameType': gameTypeController.text.trim(),
                'mode': modeController.text.trim(),
                'prize': prizeController.text.trim(),
                'maxParticipants': int.tryParse(maxParticipantsController.text.trim()) ?? 100,
                'backgroundImage': backgroundImageController.text.trim(),
                'timeLeft': timeLeftController.text.trim(),
                'status': status,
              };
              if (id == null) {
                await api.createTournament(data);
              } else {
                await api.updateTournament(id, data);
              }
              Navigator.pop(context);
              _refresh();
            },
            child: Text(id == null ? 'Add' : 'Update', style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteTournament(String id) async {
    await api.deleteTournament(id);
    _refresh();
  }

  Widget _buildStatCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _StatCard(
          label: 'Leaderboard',
          icon: Icons.emoji_events,
          color: Colors.amber,
          countFuture: api.getLeaderboardCount(),
        ),
        _StatCard(
          label: 'Tournaments',
          icon: Icons.emoji_events,
          color: Colors.blue,
          countFuture: api.getTournamentCount(),
        ),
        _StatCard(
          label: 'Users',
          icon: Icons.people,
          color: Colors.green,
          countFuture: api.getUserCount(),
        ),
        _StatCard(
          label: 'Wallet',
          icon: Icons.account_balance_wallet,
          color: Colors.purple,
          countFuture: api.getWalletCount(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181E2A),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 220,
            color: const Color(0xFF181E2A),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Icon(Icons.dashboard, color: Color(0xFF7B61FF), size: 36),
                const SizedBox(height: 24),
                _SidebarItem(icon: Icons.dashboard, label: 'Dashboard', selected: true),
                _SidebarItem(icon: Icons.emoji_events, label: 'Tournaments'),
                // Add more sidebar items as needed
                const Spacer(),
                _SidebarItem(icon: Icons.settings, label: 'Settings'),
                const SizedBox(height: 24),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: Column(
              children: [
                // Header
                Container(
                  height: 80,
                  color: const Color(0xFF232A3A),
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Admin Dashboard', style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      CircleAvatar(
                        backgroundColor: const Color(0xFF7B61FF),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                // Tournaments management section
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tournaments', style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: Text('Add Tournament', style: GoogleFonts.poppins()),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B61FF),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () => _showTournamentDialog(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<List<dynamic>>(
                    future: tournamentsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final tournaments = snapshot.data ?? [];
                      if (tournaments.isEmpty) {
                        return Center(child: Text('No tournaments found', style: GoogleFonts.poppins(color: Colors.white70)));
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        itemCount: tournaments.length,
                        separatorBuilder: (_, __) => const Divider(color: Colors.white12),
                        itemBuilder: (context, index) {
                          final t = tournaments[index];
                          return ListTile(
                            title: Text(t['title'] ?? 'Unnamed', style: GoogleFonts.poppins(color: Colors.white)),
                            subtitle: Text('${t['gameType']} • ${t['mode']} • Prize: ${t['prize']}', style: GoogleFonts.poppins(color: Colors.white70)),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Color(0xFF7B61FF)),
                                  onPressed: () => _showTournamentDialog(tournament: t, id: t['_id']),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                                  onPressed: () => _deleteTournament(t['_id']),
                                ),
                              ],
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
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  const _SidebarItem({required this.icon, required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF7B61FF).withOpacity(0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: selected ? const Color(0xFF7B61FF) : Colors.white),
        title: Text(label, style: GoogleFonts.poppins(color: selected ? const Color(0xFF7B61FF) : Colors.white)),
        onTap: () {},
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Future<int> countFuture;
  const _StatCard({required this.label, required this.icon, required this.color, required this.countFuture});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF232A3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 160,
        height: 140,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            FutureBuilder<int>(
              future: countFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                return Text(
                  '${snapshot.data ?? 0}',
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Color(0xFF7B849C))),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: color.withOpacity(0.15),
                foregroundColor: color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Manage'),
            ),
          ],
        ),
      ),
    );
  }
} 