import 'package:flutter/material.dart';

class AdminTransactionsScreen extends StatelessWidget {
  const AdminTransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232A3A),
        elevation: 0,
        title: const Text('Transactions Management', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search transactions...',
                filled: true,
                fillColor: const Color(0xFF232A3A),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF7B849C)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(const Color(0xFF232A3A)),
                  columns: const [
                    DataColumn(label: Text('ID', style: TextStyle(color: Colors.white))),
                    DataColumn(label: Text('User', style: TextStyle(color: Colors.white))),
                    DataColumn(label: Text('Amount', style: TextStyle(color: Colors.white))),
                    DataColumn(label: Text('Status', style: TextStyle(color: Colors.white))),
                    DataColumn(label: Text('Actions', style: TextStyle(color: Colors.white))),
                  ],
                  rows: List.generate(5, (index) => DataRow(cells: [
                    DataCell(Text('#TXN00$index', style: const TextStyle(color: Colors.white))),
                    DataCell(Text('User $index', style: const TextStyle(color: Colors.white))),
                    DataCell(Text(' ${(index + 1) * 100}', style: const TextStyle(color: Colors.white))),
                    DataCell(Text(index % 2 == 0 ? 'Completed' : 'Pending', style: TextStyle(color: index % 2 == 0 ? Color(0xFF7B61FF) : Colors.orange))),
                    DataCell(Row(
                      children: [
                        IconButton(icon: const Icon(Icons.check, color: Color(0xFF7B61FF)), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.close, color: Colors.redAccent), onPressed: () {}),
                      ],
                    )),
                  ])),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 