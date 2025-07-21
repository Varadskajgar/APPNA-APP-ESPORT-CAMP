import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> _formData = {
    'title': '',
    'gameType': '',
    'mode': '',
    'prize': '',
    'currentParticipants': 0,
    'maxParticipants': 100,
    'backgroundImage': '',
    'timeLeft': '',
    'status': 'upcoming',
  };
  bool _loading = false;
  String? _message;

  // Placeholder admin check
  final bool isAdmin = true;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      final response = await http.post(
        Uri.parse('http://localhost:3000/tournaments'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(_formData),
      );
      if (response.statusCode == 201) {
        setState(() {
          _message = 'Tournament created successfully!';
        });
        _formKey.currentState!.reset();
      } else {
        setState(() {
          _message = 'Failed: ${response.body}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Panel')),
        body: const Center(child: Text('Access denied.')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel - Create Tournament')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
      children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title'),
                onSaved: (v) => _formData['title'] = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Game Type'),
                onSaved: (v) => _formData['gameType'] = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Mode'),
                onSaved: (v) => _formData['mode'] = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Prize'),
                onSaved: (v) => _formData['prize'] = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Current Participants'),
                keyboardType: TextInputType.number,
                onSaved: (v) => _formData['currentParticipants'] = int.tryParse(v ?? '0') ?? 0,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Max Participants'),
                keyboardType: TextInputType.number,
                initialValue: '100',
                onSaved: (v) => _formData['maxParticipants'] = int.tryParse(v ?? '100') ?? 100,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Background Image URL'),
                onSaved: (v) => _formData['backgroundImage'] = v ?? '',
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Time Left'),
                onSaved: (v) => _formData['timeLeft'] = v ?? '',
              ),
              DropdownButtonFormField<String>(
                value: _formData['status'],
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(value: 'live', child: Text('Live')),
                  DropdownMenuItem(value: 'upcoming', child: Text('Upcoming')),
                  DropdownMenuItem(value: 'completed', child: Text('Completed')),
                ],
                onChanged: (v) => setState(() => _formData['status'] = v ?? 'upcoming'),
                onSaved: (v) => _formData['status'] = v ?? 'upcoming',
              ),
              const SizedBox(height: 24),
              if (_loading) const Center(child: CircularProgressIndicator()),
              if (_message != null) ...[
                Text(_message!, style: TextStyle(color: _message!.contains('success') ? Colors.green : Colors.red)),
                const SizedBox(height: 12),
              ],
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: const Text('Create Tournament'),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 