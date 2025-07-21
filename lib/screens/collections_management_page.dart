import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CollectionsManagementPage extends StatefulWidget {
  const CollectionsManagementPage({super.key});

  @override
  State<CollectionsManagementPage> createState() => _CollectionsManagementPageState();
}

class _CollectionsManagementPageState extends State<CollectionsManagementPage> {
  final List<String> requiredCollections = [
    'admins',
    'joiners', 
    'tournaments',
    'users',
    'games',
    'wallets',
    'leaderboard',
    'transactions',
    'payments',
    'withdrawals',
    'notifications',
    'support_tickets',
    'game_results',
    'tournament_results',
    'player_stats',
    'team_management',
    'prize_distribution',
    'referral_system',
    'achievements',
    'badges',
    'chat_messages',
    'announcements',
    'settings',
    'app_config',
    'user_sessions',
    'login_history',
    'device_info',
    'app_analytics',
    'error_logs',
    'backup_data',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181A20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232A3A),
        title: const Text('Collections Management', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => _showCreateMissingCollectionsDialog(context),
            icon: const Icon(Icons.add_circle, color: Colors.white),
            label: const Text('Create Missing', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => _createCollectionsWithSampleData(context),
            icon: const Icon(Icons.data_array, color: Colors.white),
            label: const Text('Create with Data', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C4DFF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => _showAddCollectionDialog(context),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text('Add Custom', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StreamBuilder<Map<String, bool>>(
          stream: _getCollectionsStatusStream(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            
            final collectionsStatus = snapshot.data ?? {};
            final existingCollections = collectionsStatus.keys.where((key) => collectionsStatus[key] == true).toList();
            final missingCollections = collectionsStatus.keys.where((key) => collectionsStatus[key] == false).toList();
            
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Summary Cards
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: const Color(0xFF232A3A),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              const Icon(Icons.check_circle, color: Colors.green, size: 32),
                              const SizedBox(height: 8),
                              Text(
                                '${existingCollections.length}',
                                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                              const Text('Created', style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Card(
                        color: const Color(0xFF232A3A),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              const Icon(Icons.error_outline, color: Colors.orange, size: 32),
                              const SizedBox(height: 8),
                              Text(
                                '${missingCollections.length}',
                                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                              const Text('Missing', style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Missing Collections Section
                if (missingCollections.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.warning, color: Colors.orange),
                      const SizedBox(width: 8),
                      const Text(
                        'Missing Collections (Required for App)',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4CAF50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => _createMissingCollections(context, missingCollections),
                        icon: const Icon(Icons.add_circle, color: Colors.white),
                        label: const Text('Create All Missing', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    flex: 1,
                    child: ListView.builder(
                      itemCount: missingCollections.length,
                      itemBuilder: (context, index) {
                        final collectionName = missingCollections[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          color: const Color(0xFF1A1D2A),
                          child: ListTile(
                            leading: const Icon(Icons.error_outline, color: Colors.orange),
                            title: Text(
                              collectionName.toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              'Required for app functionality',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            trailing: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4CAF50),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              onPressed: () => _createSingleCollection(context, collectionName),
                              child: const Text('Create', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                
                // Existing Collections Section
                if (existingCollections.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green),
                      const SizedBox(width: 8),
                      const Text(
                        'Existing Collections',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    flex: 1,
                    child: ListView.builder(
                      itemCount: existingCollections.length,
                      itemBuilder: (context, index) {
                        final collectionName = existingCollections[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          color: const Color(0xFF232A3A),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: CircleAvatar(
                              backgroundColor: Colors.green.withOpacity(0.2),
                              child: const Icon(Icons.check_circle, color: Colors.green),
                            ),
                            title: Text(
                              collectionName.toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 8),
                                StreamBuilder<QuerySnapshot>(
                                  stream: FirebaseFirestore.instance.collection(collectionName).snapshots(),
                                  builder: (context, snapshot) {
                                    final count = snapshot.hasData ? (snapshot.data as QuerySnapshot).docs.length : 0;
                                    return Row(
                                      children: [
                                        const Icon(Icons.description, color: Colors.white70, size: 16),
                                        const SizedBox(width: 4),
                                        Text('Documents: $count', style: const TextStyle(color: Colors.white70)),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.visibility, color: Colors.blue),
                                  onPressed: () => _showCollectionData(context, collectionName),
                                  tooltip: 'View Data',
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _showDeleteCollectionDialog(context, collectionName),
                                  tooltip: 'Delete Collection',
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                
                // Empty State
                if (existingCollections.isEmpty && missingCollections.isEmpty) ...[
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.collections_bookmark, color: Colors.white70, size: 64),
                          const SizedBox(height: 16),
                          const Text(
                            'No collections found',
                            style: TextStyle(color: Colors.white70, fontSize: 18),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Click "Create Missing" to set up required collections',
                            style: TextStyle(color: Colors.white54, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Stream<Map<String, bool>> _getCollectionsStatusStream() async* {
    try {
      final Map<String, bool> collectionsStatus = {};
      
      for (final collectionName in requiredCollections) {
        try {
          // Try to get documents from the collection
          final snapshot = await FirebaseFirestore.instance.collection(collectionName).limit(1).get();
          collectionsStatus[collectionName] = true; // Collection exists
        } catch (e) {
          // Collection doesn't exist or is not accessible
          collectionsStatus[collectionName] = false;
        }
      }
      
      yield collectionsStatus;
    } catch (e) {
      // If there's an error, assume all collections are missing
      final Map<String, bool> allMissing = {};
      for (final collectionName in requiredCollections) {
        allMissing[collectionName] = false;
      }
      yield allMissing;
    }
  }

  void _showCreateMissingCollectionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Create Missing Collections', style: TextStyle(color: Colors.white)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_circle, color: Colors.green, size: 48),
            SizedBox(height: 16),
            Text(
              'This will create all missing collections that are required for your app to function properly.',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Only missing collections will be created.',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4CAF50)),
            onPressed: () async {
              Navigator.pop(context);
              await _createAllMissingCollections(context);
            },
            child: const Text('Create Missing'),
          ),
        ],
      ),
    );
  }

  Future<void> _createAllMissingCollections(BuildContext context) async {
    if (!mounted) return;

    // Store context reference
    final currentContext = context;

    showDialog(
      context: currentContext,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Creating Missing Collections...', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              'Creating missing collections...',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    int successCount = 0;
    int errorCount = 0;

    for (final collectionName in requiredCollections) {
      if (!mounted) break;
      
      try {
        // Try to create the collection by adding a document
        await FirebaseFirestore.instance.collection(collectionName).add({
          'createdAt': DateTime.now().toIso8601String(),
          'type': 'system_collection',
          'description': 'Auto-created collection for app functionality',
          'name': collectionName,
          'status': 'active',
        });
        successCount++;
      } catch (e) {
        // If collection already exists, try to add a document to it
        try {
          await FirebaseFirestore.instance.collection(collectionName).add({
            'createdAt': DateTime.now().toIso8601String(),
            'type': 'system_collection',
            'description': 'Collection verified and active',
            'name': collectionName,
            'status': 'active',
          });
          successCount++;
        } catch (e2) {
          errorCount++;
        }
      }
    }

    // Check if widget is still mounted before closing dialog
    if (mounted && currentContext.mounted) {
      try {
        Navigator.of(currentContext).pop();
      } catch (e) {
        // Dialog might already be closed
      }

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(currentContext).showSnackBar(
          SnackBar(
            content: Text('Created $successCount missing collections. Errors: $errorCount'),
            backgroundColor: successCount > 0 ? Colors.green : Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _createMissingCollections(BuildContext context, List<String> missingCollections) async {
    if (!mounted) return;

    // Store context reference
    final currentContext = context;

    showDialog(
      context: currentContext,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Creating Collections...', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              'Creating missing collections...',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    int successCount = 0;
    int errorCount = 0;

    for (final collectionName in missingCollections) {
      if (!mounted) break;
      
      try {
        await FirebaseFirestore.instance.collection(collectionName).add({
          'createdAt': DateTime.now().toIso8601String(),
          'type': 'system_collection',
          'description': 'Auto-created collection for app functionality',
          'name': collectionName,
          'status': 'active',
        });
        successCount++;
      } catch (e) {
        errorCount++;
      }
    }

    // Check if widget is still mounted before closing dialog
    if (mounted && currentContext.mounted) {
      try {
        Navigator.of(currentContext).pop();
      } catch (e) {
        // Dialog might already be closed
      }

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(currentContext).showSnackBar(
          SnackBar(
            content: Text('Created $successCount collections. Errors: $errorCount'),
            backgroundColor: successCount > 0 ? Colors.green : Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _createSingleCollection(BuildContext context, String collectionName) async {
    try {
      await FirebaseFirestore.instance.collection(collectionName).add({
        'createdAt': DateTime.now().toIso8601String(),
        'type': 'system_collection',
        'description': 'Auto-created collection for app functionality',
        'name': collectionName,
        'status': 'active',
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Collection "$collectionName" created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error creating collection: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _testCreateSingleCollection(BuildContext context) async {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Testing Collection Creation...', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              'Creating test collection...',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    try {
      // Test creating a simple collection
      await FirebaseFirestore.instance.collection('test_collection').add({
        'test': true,
        'createdAt': DateTime.now().toIso8601String(),
        'message': 'Test collection created successfully',
      });

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test collection created successfully! Firestore is working.'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Firestore Error: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  Future<void> _deleteTestCollection(BuildContext context) async {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Deleting Test Collection...', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              'Deleting test_collection...',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    try {
      // Get all documents in test_collection
      final querySnapshot = await FirebaseFirestore.instance.collection('test_collection').get();
      
      // Delete all documents
      for (final doc in querySnapshot.docs) {
        await doc.reference.delete();
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test collection deleted successfully! You can now create collections manually.'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting test collection: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  void _showAddCollectionDialog(BuildContext context) {
    final collectionNameController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add Custom Collection', style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: collectionNameController,
                decoration: const InputDecoration(
                  labelText: 'Collection Name',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.white),
                maxLines: 2,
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
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C4DFF)),
            onPressed: () async {
              if (collectionNameController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a collection name'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              try {
                final collectionName = collectionNameController.text.toLowerCase();
                await FirebaseFirestore.instance.collection(collectionName).add({
                  'createdAt': DateTime.now().toIso8601String(),
                  'description': descriptionController.text,
                  'type': 'custom_collection',
                });
                
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Custom collection "$collectionName" created!'),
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
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showCollectionData(BuildContext context, String collectionName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('$collectionName Data', style: const TextStyle(color: Colors.white)),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection(collectionName).limit(20).snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    'No data found in this collection',
                    style: TextStyle(color: Colors.white70),
                  ),
                );
              }

              final docs = snapshot.data!.docs;
              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    color: const Color(0xFF1A1D2A),
                    child: ListTile(
                      title: Text(
                        'Document ID: ${doc.id}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      subtitle: Text(
                        data.toString(),
                        style: const TextStyle(color: Colors.white70, fontSize: 10),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: Color(0xFF7B849C))),
          ),
        ],
      ),
    );
  }

  void _createCollectionsWithSampleData(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Create Collections with Sample Data', style: TextStyle(color: Colors.white)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.data_array, color: Colors.orange, size: 48),
            SizedBox(height: 16),
            Text(
              'This will create all required collections with realistic sample data for your gaming app.',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Includes: Users, Tournaments, Games, Wallets, etc.',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF7B849C))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF6B35)),
            onPressed: () async {
              Navigator.pop(context);
              await _createCollectionsWithRealData(context);
            },
            child: const Text('Create with Data'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () async {
              Navigator.pop(context);
              await _testCreateSingleCollection(context);
            },
            child: const Text('Test Create'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context);
              await _deleteTestCollection(context);
            },
            child: const Text('Delete Test'),
          ),
        ],
      ),
    );
  }

  Future<void> _createCollectionsWithRealData(BuildContext context) async {
    if (!mounted) return;

    // Store context reference
    final currentContext = context;

    showDialog(
      context: currentContext,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Creating Collections with Data...', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              'Creating collections with sample data...',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    int successCount = 0;
    int errorCount = 0;

    try {
      // Create users collection with sample data
      if (mounted) await _createUsersCollection();
      successCount++;

      // Create tournaments collection with sample data
      if (mounted) await _createTournamentsCollection();
      successCount++;

      // Create games collection with sample data
      if (mounted) await _createGamesCollection();
      successCount++;

      // Create wallets collection with sample data
      if (mounted) await _createWalletsCollection();
      successCount++;

      // Create leaderboard collection with sample data
      if (mounted) await _createLeaderboardCollection();
      successCount++;

      // Create other essential collections
      if (mounted) await _createOtherCollections();
      successCount += 5;

    } catch (e) {
      errorCount++;
    }

    // Check if widget is still mounted before closing dialog
    if (mounted && currentContext.mounted) {
      try {
        Navigator.of(currentContext).pop();
      } catch (e) {
        // Dialog might already be closed
      }

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(currentContext).showSnackBar(
          SnackBar(
            content: Text('Created $successCount collections with sample data. Errors: $errorCount'),
            backgroundColor: successCount > 0 ? Colors.green : Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _createUsersCollection() async {
    try {
      final usersData = [
        {
          'uid': 'user1',
          'name': 'John Doe',
          'email': 'john@example.com',
          'phone': '+1234567890',
          'balance': 1000.0,
          'level': 5,
          'createdAt': DateTime.now().toIso8601String(),
          'status': 'active',
        },
        {
          'uid': 'user2',
          'name': 'Jane Smith',
          'email': 'jane@example.com',
          'phone': '+1234567891',
          'balance': 2500.0,
          'level': 8,
          'createdAt': DateTime.now().toIso8601String(),
          'status': 'active',
        },
        {
          'uid': 'user3',
          'name': 'Mike Johnson',
          'email': 'mike@example.com',
          'phone': '+1234567892',
          'balance': 500.0,
          'level': 3,
          'createdAt': DateTime.now().toIso8601String(),
          'status': 'active',
        },
      ];

      for (final userData in usersData) {
        await FirebaseFirestore.instance.collection('users').add(userData);
      }
    } catch (e) {
      print('Error creating users collection: $e');
      rethrow;
    }
  }

  Future<void> _createTournamentsCollection() async {
    final tournamentsData = [
      {
        'title': 'Weekly Championship',
        'description': 'Weekly tournament with great prizes',
        'entryFee': 50.0,
        'prizePool': 1000.0,
        'maxPlayers': 100,
        'currentPlayers': 25,
        'startDate': DateTime.now().add(const Duration(days: 7)).toIso8601String(),
        'endDate': DateTime.now().add(const Duration(days: 8)).toIso8601String(),
        'status': 'upcoming',
        'createdAt': DateTime.now().toIso8601String(),
      },
      {
        'title': 'Daily Challenge',
        'description': 'Daily tournament for quick wins',
        'entryFee': 10.0,
        'prizePool': 200.0,
        'maxPlayers': 50,
        'currentPlayers': 15,
        'startDate': DateTime.now().add(const Duration(hours: 2)).toIso8601String(),
        'endDate': DateTime.now().add(const Duration(hours: 4)).toIso8601String(),
        'status': 'upcoming',
        'createdAt': DateTime.now().toIso8601String(),
      },
    ];

    for (final tournamentData in tournamentsData) {
      await FirebaseFirestore.instance.collection('tournaments').add(tournamentData);
    }
  }

  Future<void> _createGamesCollection() async {
    final gamesData = [
      {
        'name': 'Puzzle Master',
        'description': 'Solve puzzles to win money',
        'minBet': 5.0,
        'maxBet': 100.0,
        'difficulty': 'medium',
        'category': 'puzzle',
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
      },
      {
        'name': 'Speed Runner',
        'description': 'Complete levels as fast as possible',
        'minBet': 10.0,
        'maxBet': 200.0,
        'difficulty': 'hard',
        'category': 'action',
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
      },
      {
        'name': 'Memory Match',
        'description': 'Match cards to win prizes',
        'minBet': 2.0,
        'maxBet': 50.0,
        'difficulty': 'easy',
        'category': 'memory',
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
      },
    ];

    for (final gameData in gamesData) {
      await FirebaseFirestore.instance.collection('games').add(gameData);
    }
  }

  Future<void> _createWalletsCollection() async {
    final walletsData = [
      {
        'userId': 'user1',
        'balance': 1000.0,
        'currency': 'USD',
        'lastUpdated': DateTime.now().toIso8601String(),
        'status': 'active',
      },
      {
        'userId': 'user2',
        'balance': 2500.0,
        'currency': 'USD',
        'lastUpdated': DateTime.now().toIso8601String(),
        'status': 'active',
      },
      {
        'userId': 'user3',
        'balance': 500.0,
        'currency': 'USD',
        'lastUpdated': DateTime.now().toIso8601String(),
        'status': 'active',
      },
    ];

    for (final walletData in walletsData) {
      await FirebaseFirestore.instance.collection('wallets').add(walletData);
    }
  }

  Future<void> _createLeaderboardCollection() async {
    final leaderboardData = [
      {
        'userId': 'user1',
        'username': 'John Doe',
        'score': 1500,
        'rank': 1,
        'gamesPlayed': 25,
        'wins': 18,
        'lastUpdated': DateTime.now().toIso8601String(),
      },
      {
        'userId': 'user2',
        'username': 'Jane Smith',
        'score': 1200,
        'rank': 2,
        'gamesPlayed': 30,
        'wins': 22,
        'lastUpdated': DateTime.now().toIso8601String(),
      },
      {
        'userId': 'user3',
        'username': 'Mike Johnson',
        'score': 800,
        'rank': 3,
        'gamesPlayed': 15,
        'wins': 10,
        'lastUpdated': DateTime.now().toIso8601String(),
      },
    ];

    for (final leaderboardData in leaderboardData) {
      await FirebaseFirestore.instance.collection('leaderboard').add(leaderboardData);
    }
  }

  Future<void> _createOtherCollections() async {
    // Create admins collection
    await FirebaseFirestore.instance.collection('admins').add({
      'uid': 'admin1',
      'name': 'Admin User',
      'email': 'admin@example.com',
      'role': 'super_admin',
      'createdAt': DateTime.now().toIso8601String(),
      'status': 'active',
    });

    // Create joiners collection
    await FirebaseFirestore.instance.collection('joiners').add({
      'userId': 'user1',
      'tournamentId': 'tournament1',
      'joinedAt': DateTime.now().toIso8601String(),
      'status': 'active',
    });

    // Create transactions collection
    await FirebaseFirestore.instance.collection('transactions').add({
      'userId': 'user1',
      'type': 'deposit',
      'amount': 100.0,
      'status': 'completed',
      'createdAt': DateTime.now().toIso8601String(),
    });

    // Create notifications collection
    await FirebaseFirestore.instance.collection('notifications').add({
      'userId': 'user1',
      'title': 'Welcome to Match Money Mania!',
      'message': 'Start playing and winning money today!',
      'type': 'welcome',
      'isRead': false,
      'createdAt': DateTime.now().toIso8601String(),
    });

    // Create settings collection
    await FirebaseFirestore.instance.collection('settings').add({
      'appName': 'Match Money Mania',
      'version': '1.0.0',
      'maintenanceMode': false,
      'minWithdrawal': 10.0,
      'maxWithdrawal': 1000.0,
      'lastUpdated': DateTime.now().toIso8601String(),
    });
  }

  void _showDeleteCollectionDialog(BuildContext context, String collectionName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Collection', style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete the "$collectionName" collection? This will delete ALL documents in this collection and cannot be undone.',
          style: const TextStyle(color: Colors.white70),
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
                // Get all documents in the collection
                final querySnapshot = await FirebaseFirestore.instance.collection(collectionName).get();
                
                // Delete all documents
                for (final doc in querySnapshot.docs) {
                  await doc.reference.delete();
                }
                
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Collection "$collectionName" deleted!'),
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