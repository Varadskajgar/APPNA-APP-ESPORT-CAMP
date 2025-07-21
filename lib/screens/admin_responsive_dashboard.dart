import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'tournament_management_page.dart';
import 'games_management_page.dart';
import 'users_management_page.dart';
import 'wallet_management_page.dart';
import 'admins_management_page.dart';
import 'joiners_management_page.dart';
import 'leaderboard_management_page.dart';
import 'collections_management_page.dart';

class AdminResponsiveDashboard extends StatefulWidget {
  const AdminResponsiveDashboard({super.key});

  @override
  State<AdminResponsiveDashboard> createState() => _AdminResponsiveDashboardState();
}

class _AdminResponsiveDashboardState extends State<AdminResponsiveDashboard> {
  final bool _drawerOpen = false;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        return Scaffold(
          backgroundColor: const Color(0xFF181A20),
          drawer: isMobile ? Drawer(child: _Sidebar(selectedIndex: _selectedIndex, onSelect: (i) => setState(() { _selectedIndex = i; Navigator.pop(context); }))) : null,
          body: Row(
            children: [
              if (!isMobile) _Sidebar(selectedIndex: _selectedIndex, onSelect: (i) => setState(() => _selectedIndex = i)),
              Expanded(
                child: Column(
                  children: [
                    _Header(isMobile: isMobile, onMenu: isMobile ? () => Scaffold.of(context).openDrawer() : null),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: isMobile
                            ? SingleChildScrollView(
                                child: Column(
                                  children: [
                                    _DashboardCards(isMobile: true),
                                    const SizedBox(height: 24),
                                    _RecentFilesTable(isMobile: true),
                                    const SizedBox(height: 24),
                                    _StorageDetails(isMobile: true),
                                  ],
                                ),
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _DashboardCards(isMobile: false),
                                        const SizedBox(height: 24),
                                        Expanded(child: _RecentFilesTable(isMobile: false)),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    flex: 1,
                                    child: _StorageDetails(isMobile: false),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  const _Sidebar({required this.selectedIndex, required this.onSelect});
  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.dashboard, 'label': 'Dashboard'},
      {'icon': Icons.emoji_events, 'label': 'Tournaments'},
      {'icon': Icons.group, 'label': 'Joiners'},
      {'icon': Icons.person, 'label': 'Users'},
      {'icon': Icons.admin_panel_settings, 'label': 'Admins'},
    ];
    return Container(
      width: 220,
      color: const Color(0xFF232A3A),
      child: Column(
        children: [
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.shop, color: Color(0xFF6C4DFF), size: 32),
              SizedBox(width: 8),
              Text('Shop', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            ],
          ),
          const SizedBox(height: 32),
          ...List.generate(items.length, (i) {
            final selected = i == selectedIndex;
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF6C4DFF).withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(items[i]['icon'] as IconData, color: selected ? const Color(0xFF6C4DFF) : Colors.white),
                title: Text(items[i]['label'] as String, style: TextStyle(color: selected ? const Color(0xFF6C4DFF) : Colors.white)),
                onTap: () => onSelect(i),
              ),
            );
          }),
          const Spacer(),
          const Divider(color: Color(0xFF353A4D)),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text('Logout', style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final bool isMobile;
  final VoidCallback? onMenu;
  const _Header({required this.isMobile, this.onMenu});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      color: const Color(0xFF232A3A),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: onMenu,
            ),
          const Text('Dashboard', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const Spacer(),
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  if (!isMobile)
                    SizedBox(
                      width: 180,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C4DFF),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        ),
                        onPressed: () => showDialog(
                          context: context,
                          builder: (context) => _AddCollectionsDialog(),
                        ),
                        child: const Text('+ Add Collections', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    ),
                    onPressed: () => showDialog(
                      context: context,
                      builder: (context) => _AddTournamentDialog(),
                    ),
                    child: const Text('+ Add Tournament', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 24),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color(0xFF6C4DFF),
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      if (!isMobile) ...[
                        const SizedBox(width: 8),
                        const Text('Angelina Joli', style: TextStyle(color: Colors.white)),
                        const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddCollectionsDialog extends StatefulWidget {
  @override
  State<_AddCollectionsDialog> createState() => _AddCollectionsDialogState();
}

class _AddCollectionsDialogState extends State<_AddCollectionsDialog> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String type = '';
  String description = '';
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF232A3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Add Collection', style: TextStyle(color: Colors.white)),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Name', labelStyle: TextStyle(color: Colors.white70)),
              style: const TextStyle(color: Colors.white),
              onChanged: (v) => name = v,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Type', labelStyle: TextStyle(color: Colors.white70)),
              style: const TextStyle(color: Colors.white),
              onChanged: (v) => type = v,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Description', labelStyle: TextStyle(color: Colors.white70)),
              style: const TextStyle(color: Colors.white),
              onChanged: (v) => description = v,
            ),
            if (loading) const Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator()),
            if (message != null) Padding(padding: const EdgeInsets.all(8), child: Text(message!, style: const TextStyle(color: Colors.green))),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: loading ? null : () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C4DFF)),
          onPressed: loading
              ? null
              : () async {
                  if (!_formKey.currentState!.validate()) return;
                  setState(() { loading = true; message = null; });
                  await FirebaseFirestore.instance.collection('collections').add({
                    'name': name,
                    'type': type,
                    'description': description,
                    'createdAt': DateTime.now().toIso8601String(),
                  });
                  setState(() { loading = false; message = 'Collection created!'; });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Collection created successfully!')),
                  );
                },
          child: const Text('Create'),
        ),
      ],
    );
  }
}

class _AddTournamentDialog extends StatefulWidget {
  @override
  State<_AddTournamentDialog> createState() => _AddTournamentDialogState();
}

class _AddTournamentDialogState extends State<_AddTournamentDialog> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String date = '';
  String time = '';
  String prize = '';
  String entryFee = '';
  String mode = '';
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF232A3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Add Tournament', style: TextStyle(color: Colors.white)),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => title = v,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Date (e.g. 05.05.23)', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => date = v,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Time (e.g. 10:00 am)', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => time = v,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Prize', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => prize = v,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Entry Fee', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => entryFee = v,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Mode', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => mode = v,
              ),
              if (loading) const Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator()),
              if (message != null) Padding(padding: const EdgeInsets.all(8), child: Text(message!, style: const TextStyle(color: Colors.green))),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: loading ? null : () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2196F3)),
          onPressed: loading
              ? null
              : () async {
                  if (!_formKey.currentState!.validate()) return;
                  setState(() { loading = true; message = null; });
                  await FirebaseFirestore.instance.collection('tournaments').add({
                    'title': title,
                    'date': date,
                    'time': time,
                    'prize': prize,
                    'entryFee': entryFee,
                    'mode': mode,
                    'createdAt': DateTime.now().toIso8601String(),
                  });
                  setState(() { loading = false; message = 'Tournament added!'; });
                },
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class _DashboardCards extends StatelessWidget {
  final bool isMobile;
  const _DashboardCards({required this.isMobile});
  @override
  Widget build(BuildContext context) {
    final children = [
      _FirestoreCountCard(
        icon: Icons.emoji_events,
        label: 'Leaderboard',
        color: Colors.amber,
        collection: 'leaderboard',
        onTap: () {
          // TODO: Navigate to leaderboard page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LeaderboardManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.emoji_events,
        label: 'Tournaments',
        color: Colors.blue,
        collection: 'tournaments',
        onTap: () {
          // TODO: Navigate to tournaments page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TournamentManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.person,
        label: 'Users',
        color: Colors.green,
        collection: 'users',
        onTap: () {
          // TODO: Navigate to users page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const UsersManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.account_balance_wallet,
        label: 'Wallet',
        color: Colors.purple,
        collection: 'wallets',
        onTap: () {
          // TODO: Navigate to wallet page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const WalletManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.admin_panel_settings,
        label: 'Admins',
        color: Colors.deepPurple,
        collection: 'admins',
        onTap: () {
          // TODO: Navigate to admins page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AdminsManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.group,
        label: 'Joiners',
        color: Colors.orange,
        collection: 'joiners',
        onTap: () {
          // TODO: Navigate to joiners page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const JoinersManagementPage()),
          );
        },
      ),
      _FirestoreCountCard(
        icon: Icons.sports_esports,
        label: 'Games',
        color: Colors.teal,
        collection: 'games',
        onTap: () {
          // TODO: Navigate to games page
        },
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GamesManagementPage()),
          );
        },
      ),
      _CollectionsCard(
        onManage: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CollectionsManagementPage()),
          );
        },
      ),
    ];
    if (isMobile) {
      return GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.1,
        children: children,
      );
    } else {
      return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: children.map((c) => SizedBox(width: 200, child: c)).toList(),
      );
    }
  }
}

class _FirestoreCountCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String collection;
  final VoidCallback? onTap;
  final VoidCallback? onManage;
  const _FirestoreCountCard({
    required this.icon, 
    required this.label, 
    required this.color, 
    required this.collection, 
    this.onTap,
    this.onManage,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF232A3A),
            borderRadius: BorderRadius.circular(20),
          ),
          child: StreamBuilder(
            stream: FirebaseFirestore.instance.collection(collection).snapshots(),
            builder: (context, snapshot) {
              final count = snapshot.hasData ? (snapshot.data as QuerySnapshot).docs.length : 0;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundColor: color.withOpacity(0.15),
                        child: Icon(icon, color: color),
                      ),
                      if (onManage != null)
                        IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white70, size: 20),
                          onPressed: onManage,
                          tooltip: 'Manage $label',
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('$count', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 12),
                  if (onManage != null)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color.withOpacity(0.2),
                          foregroundColor: color,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                        onPressed: onManage,
                        child: const Text('Manage', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CollectionsCard extends StatelessWidget {
  final VoidCallback? onManage;
  const _CollectionsCard({this.onManage});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onManage,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF232A3A),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.indigo.withOpacity(0.15),
                    child: const Icon(Icons.collections_bookmark, color: Colors.indigo),
                  ),
                  if (onManage != null)
                    GestureDetector(
                      onTap: onManage,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        child: const Icon(Icons.settings, color: Colors.white70, size: 16),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Collections', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              StreamBuilder<List<String>>(
                stream: _getCollectionsStream(),
                builder: (context, snapshot) {
                  final collections = snapshot.data ?? [];
                  return Text('${collections.length}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18));
                },
              ),
              const SizedBox(height: 12),
              if (onManage != null)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo.withOpacity(0.2),
                      foregroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: onManage,
                    child: const Text('Manage', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Stream<List<String>> _getCollectionsStream() async* {
    // Static list of known collections
    final knownCollections = [
      'admins',
      'joiners', 
      'tournaments',
      'users',
      'games',
      'wallets',
      'leaderboard',
    ];
    yield knownCollections;
  }
}

class _RecentFilesTable extends StatelessWidget {
  final bool isMobile;
  const _RecentFilesTable({required this.isMobile});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF232A3A),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recent Tournaments', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                SizedBox(width: 8),
                SizedBox(
                  width: 120,
                  child: Text('Title', style: TextStyle(color: Color(0xFF7B849C))),
                ),
                SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: Text('Date', style: TextStyle(color: Color(0xFF7B849C))),
                ),
                SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: Text('Time', style: TextStyle(color: Color(0xFF7B849C))),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0xFF353A4D)),
          SizedBox(
            height: isMobile ? 240 : 320,
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('tournaments').orderBy('date', descending: true).limit(10).snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('No tournaments found', style: TextStyle(color: Colors.white70)));
                }
                final files = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: files.length,
                  itemBuilder: (context, i) {
                    final data = files[i].data() as Map<String, dynamic>;
                    final color = Colors.primaries[i % Colors.primaries.length];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 120,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: color.withOpacity(0.15),
                                    child: Icon(Icons.insert_drive_file, color: color),
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(child: Text(data['title'] ?? '', style: const TextStyle(color: Colors.white), overflow: TextOverflow.ellipsis)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 80,
                              child: Text(data['date'] ?? '', style: const TextStyle(color: Colors.white)),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 80,
                              child: Text(data['time'] ?? '', style: const TextStyle(color: Colors.white)),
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
        ],
      ),
    );
  }
}

class _StorageDetails extends StatelessWidget {
  final bool isMobile;
  const _StorageDetails({required this.isMobile});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF232A3A),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Storage Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SizedBox(
            height: isMobile ? 100 : 120,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(value: 29.1, color: Colors.blue, radius: 24, title: ''),
                  PieChartSectionData(value: 15.3, color: Colors.green, radius: 24, title: ''),
                  PieChartSectionData(value: 7.3, color: Colors.orange, radius: 24, title: ''),
                  PieChartSectionData(value: 1.9, color: Colors.yellow, radius: 24, title: ''),
                ],
                centerSpaceRadius: isMobile ? 24 : 32,
                sectionsSpace: 2,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                Row(
                  children: const [
                    Icon(Icons.insert_drive_file, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Documents Files', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 8),
                    Text('1.9GB', style: TextStyle(color: Colors.white)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.movie, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Media Files', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 8),
                    Text('15.3GB', style: TextStyle(color: Colors.white)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.folder, color: Colors.orange),
                    SizedBox(width: 8),
                    Text('Other Files', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 8),
                    Text('7.3GB', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 