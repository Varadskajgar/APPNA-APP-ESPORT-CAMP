import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminTournamentsScreen extends StatefulWidget {
  const AdminTournamentsScreen({super.key});

  @override
  State<AdminTournamentsScreen> createState() => _AdminTournamentsScreenState();
}

class _AdminTournamentsScreenState extends State<AdminTournamentsScreen> {
  final _titleController = TextEditingController();
  final _maxPlayersController = TextEditingController();
  final _entryFeeController = TextEditingController();
  final _modeController = TextEditingController();
  final _prizeController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  double? prize1;
  double? prize2;
  double? prize3;

  String _selectedMode = 'freefire';
  final List<Map<String, String>> _modes = [
    {'label': 'Free Fire', 'value': 'freefire'},
    {'label': 'BGMI', 'value': 'bgmi'},
  ];

  String _selectedGameType = 'freefire';
  final List<Map<String, String>> _gameTypes = [
    {'label': 'Free Fire', 'value': 'freefire'},
    {'label': 'BGMI', 'value': 'bgmi'},
    // Add more games here if needed
  ];

  void _updatePrizes(String value) {
    final total = double.tryParse(value);
    setState(() {
      if (total != null) {
        prize1 = (total * 0.4).floorToDouble();
        prize2 = (total * 0.3).floorToDouble();
        prize3 = (total * 0.2).floorToDouble();
      } else {
        prize1 = null;
        prize2 = null;
        prize3 = null;
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _maxPlayersController.dispose();
    _entryFeeController.dispose();
    _modeController.dispose();
    _prizeController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232A3A),
        elevation: 0,
        title: const Text('Create Tournament', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedGameType,
                decoration: const InputDecoration(labelText: 'Game Type'),
                dropdownColor: const Color(0xFF232A3A),
                style: const TextStyle(color: Colors.white),
                items: _gameTypes.map((game) => DropdownMenuItem(
                  value: game['value'],
                  child: Text(game['label']!, style: const TextStyle(color: Colors.white)),
                )).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedGameType = value ?? 'freefire';
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _maxPlayersController,
                decoration: const InputDecoration(labelText: 'Max Players'),
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _entryFeeController,
                decoration: const InputDecoration(labelText: 'Entry Fee'),
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedMode,
                decoration: const InputDecoration(labelText: 'Mode'),
                dropdownColor: const Color(0xFF232A3A),
                style: const TextStyle(color: Colors.white),
                items: _modes.map((mode) => DropdownMenuItem(
                  value: mode['value'],
                  child: Text(mode['label']!, style: const TextStyle(color: Colors.white)),
                )).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMode = value ?? 'freefire';
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _prizeController,
                decoration: const InputDecoration(labelText: 'Winning Prize (total)'),
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.white),
                onChanged: _updatePrizes,
              ),
              if (prize1 != null && prize2 != null && prize3 != null) ...[
                const SizedBox(height: 8),
                Text('1st Prize: 40% =  ${prize1!.toStringAsFixed(0)}', style: TextStyle(color: Colors.white)),
                Text('2nd Prize: 30% =  ${prize2!.toStringAsFixed(0)}', style: TextStyle(color: Colors.white)),
                Text('3rd Prize: 20% =  ${prize3!.toStringAsFixed(0)}', style: TextStyle(color: Colors.white)),
              ],
              const SizedBox(height: 16),
              TextField(
                controller: _dateController,
                decoration: const InputDecoration(labelText: 'Date (e.g. 24 Jun)'),
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _timeController,
                decoration: const InputDecoration(labelText: 'Time (e.g. 10:10 am/pm)'),
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7B61FF)),
                  child: const Text('Create Tournament'),
                  onPressed: () async {
                    try {
                      await FirebaseFirestore.instance.collection('tournaments').add({
                        'title': _titleController.text,
                        'gameType': _selectedGameType,
                        'maxPlayers': _maxPlayersController.text,
                        'entryFee': _entryFeeController.text,
                        'mode': _selectedMode,
                        'prize': _prizeController.text,
                        'prize1': prize1,
                        'prize2': prize2,
                        'prize3': prize3,
                        'date': _dateController.text,
                        'time': _timeController.text,
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Tournament created successfully!')),
                      );
                      _titleController.clear();
                      _maxPlayersController.clear();
                      _entryFeeController.clear();
                      _prizeController.clear();
                      _dateController.clear();
                      _timeController.clear();
                      setState(() {
                        prize1 = null;
                        prize2 = null;
                        prize3 = null;
                      });
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to create tournament: $e')),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 40),
              const Divider(color: Colors.white24),
              const SizedBox(height: 16),
              const Text('All Tournaments', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('tournaments').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No tournaments found', style: TextStyle(color: Colors.white70)));
                  }
                  final tournaments = snapshot.data!.docs;
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: tournaments.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final data = tournaments[index].data() as Map<String, dynamic>;
                      return Card(
                        color: const Color(0xFF232A3A),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          leading: _GameLogo(mode: (data['mode'] ?? '').toString()),
                          title: Text(data['title'] ?? '', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Max Players: ${data['maxPlayers'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                              Text('Entry Fee: ${data['entryFee'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                              Text('Mode: ${data['mode'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                              Text('Prize: ${data['prize'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                              if (data['prize1'] != null && data['prize2'] != null && data['prize3'] != null)
                                Text('1st: ${data['prize1']}  2nd: ${data['prize2']}  3rd: ${data['prize3']}', style: const TextStyle(color: Color(0xFF7B849C))),
                              Text('Date: ${data['date'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                              Text('Time: ${data['time'] ?? ''}', style: const TextStyle(color: Color(0xFF7B849C))),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.amber),
                                tooltip: 'Edit',
                                onPressed: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (context) => _EditTournamentDialog(
                                      docRef: tournaments[index].reference,
                                      data: data,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            tooltip: 'Delete',
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: const Color(0xFF232A3A),
                                  title: const Text('Delete Tournament', style: TextStyle(color: Colors.white)),
                                  content: const Text('Are you sure you want to delete this tournament?', style: TextStyle(color: Colors.white70)),
                                  actions: [
                                    TextButton(
                                      child: const Text('Cancel', style: TextStyle(color: Colors.white)),
                                      onPressed: () => Navigator.of(context).pop(false),
                                    ),
                                    TextButton(
                                      child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
                                      onPressed: () => Navigator.of(context).pop(true),
                                    ),
                                  ],
                                ),
                              );
                              if (confirm == true) {
                                await tournaments[index].reference.delete();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Tournament deleted')),
                                );
                              }
                            },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameLogo extends StatelessWidget {
  final String mode;
  const _GameLogo({required this.mode});

  @override
  Widget build(BuildContext context) {
    String asset;
    switch (mode.toLowerCase()) {
      case 'freefire':
        asset = 'assets/images/freefire.png';
        break;
      case 'bgmi':
        asset = 'assets/images/bgmi.png';
        break;
      default:
        asset = 'assets/images/freefire.png'; // fallback or generic logo
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(asset, width: 48, height: 48, fit: BoxFit.cover),
    );
  }
}

class _EditTournamentDialog extends StatefulWidget {
  final DocumentReference docRef;
  final Map<String, dynamic> data;
  const _EditTournamentDialog({required this.docRef, required this.data});

  @override
  State<_EditTournamentDialog> createState() => _EditTournamentDialogState();
}

class _EditTournamentDialogState extends State<_EditTournamentDialog> {
  late TextEditingController titleController;
  late TextEditingController maxPlayersController;
  late TextEditingController entryFeeController;
  late TextEditingController prizeController;
  late TextEditingController dateController;
  late TextEditingController timeController;
  late String selectedMode;
  late String selectedGameType;
  double? prize1;
  double? prize2;
  double? prize3;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.data['title'] ?? '');
    maxPlayersController = TextEditingController(text: widget.data['maxPlayers'] ?? '');
    entryFeeController = TextEditingController(text: widget.data['entryFee'] ?? '');
    prizeController = TextEditingController(text: widget.data['prize'] ?? '');
    dateController = TextEditingController(text: widget.data['date'] ?? '');
    timeController = TextEditingController(text: widget.data['time'] ?? '');
    selectedMode = widget.data['mode'] ?? 'freefire';
    selectedGameType = widget.data['gameType'] ?? 'freefire';
    prize1 = widget.data['prize1']?.toDouble();
    prize2 = widget.data['prize2']?.toDouble();
    prize3 = widget.data['prize3']?.toDouble();
  }

  void _updatePrizes(String value) {
    final total = double.tryParse(value);
    setState(() {
      if (total != null) {
        prize1 = (total * 0.4).floorToDouble();
        prize2 = (total * 0.3).floorToDouble();
        prize3 = (total * 0.2).floorToDouble();
      } else {
        prize1 = null;
        prize2 = null;
        prize3 = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF232A3A),
      title: const Text('Edit Tournament', style: TextStyle(color: Colors.white)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedGameType,
              decoration: const InputDecoration(labelText: 'Game Type'),
              dropdownColor: const Color(0xFF232A3A),
              style: const TextStyle(color: Colors.white),
              items: [
                DropdownMenuItem(value: 'freefire', child: Text('Free Fire', style: TextStyle(color: Colors.white))),
                DropdownMenuItem(value: 'bgmi', child: Text('BGMI', style: TextStyle(color: Colors.white))),
              ],
              onChanged: (v) => setState(() => selectedGameType = v ?? 'freefire'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: maxPlayersController,
              decoration: const InputDecoration(labelText: 'Max Players'),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: entryFeeController,
              decoration: const InputDecoration(labelText: 'Entry Fee'),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedMode,
              decoration: const InputDecoration(labelText: 'Mode'),
              dropdownColor: const Color(0xFF232A3A),
              style: const TextStyle(color: Colors.white),
              items: [
                DropdownMenuItem(value: 'freefire', child: Text('Free Fire', style: TextStyle(color: Colors.white))),
                DropdownMenuItem(value: 'bgmi', child: Text('BGMI', style: TextStyle(color: Colors.white))),
              ],
              onChanged: (v) => setState(() => selectedMode = v ?? 'freefire'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: prizeController,
              decoration: const InputDecoration(labelText: 'Winning Prize (total)'),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              onChanged: _updatePrizes,
            ),
            if (prize1 != null && prize2 != null && prize3 != null) ...[
              const SizedBox(height: 8),
              Text('1st Prize: 40% =  ${prize1!.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white)),
              Text('2nd Prize: 30% =  ${prize2!.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white)),
              Text('3rd Prize: 20% =  ${prize3!.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white)),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: 'Date (e.g. 24 Jun)'),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: timeController,
              decoration: const InputDecoration(labelText: 'Time (e.g. 10:10 am/pm)'),
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7B61FF)),
          onPressed: () async {
            await widget.docRef.update({
              'title': titleController.text,
              'gameType': selectedGameType,
              'maxPlayers': maxPlayersController.text,
              'entryFee': entryFeeController.text,
              'mode': selectedMode,
              'prize': prizeController.text,
              'prize1': prize1,
              'prize2': prize2,
              'prize3': prize3,
              'date': dateController.text,
              'time': timeController.text,
            });
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Tournament updated!')),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
} 