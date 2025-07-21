import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://<your-backend-ip>:5000'; // Change to your backend IP or localhost

  // USERS
  Future<List<dynamic>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load users');
    }
  }

  Future<dynamic> getUser(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/users/$id'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load user');
    }
  }

  Future<dynamic> createUser(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create user');
    }
  }

  Future<dynamic> updateUser(String id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update user');
    }
  }

  Future<void> deleteUser(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/users/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete user');
    }
  }

  // GAMES
  Future<List<dynamic>> getGames() async {
    final response = await http.get(Uri.parse('$baseUrl/games'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load games');
    }
  }

  // Add similar CRUD methods for games, tournaments, joiners, admins, collections, wallets, etc.
  // ...

  // GLOBAL LEADERBOARD
  Future<List<dynamic>> getGlobalLeaderboard() async {
    final response = await http.get(Uri.parse('$baseUrl/leaderboard/global'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load global leaderboard');
    }
  }

  // GUILD LEADERBOARD
  Future<List<dynamic>> getGuildLeaderboard() async {
    final response = await http.get(Uri.parse('$baseUrl/leaderboard/guilds'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load guild leaderboard');
    }
  }

  // TOURNAMENTS
  Future<List<dynamic>> getTournaments() async {
    final response = await http.get(Uri.parse('$baseUrl/tournaments'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load tournaments');
    }
  }

  Future<dynamic> createTournament(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tournaments'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create tournament');
    }
  }

  Future<dynamic> updateTournament(String id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/tournaments/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update tournament');
    }
  }

  Future<void> deleteTournament(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/tournaments/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete tournament');
    }
  }

  // DASHBOARD COUNTS
  Future<int> getUserCount() async {
    final response = await http.get(Uri.parse('$baseUrl/users/count'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['count'];
    } else {
      throw Exception('Failed to load user count');
    }
  }

  Future<int> getTournamentCount() async {
    final response = await http.get(Uri.parse('$baseUrl/tournaments/count'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['count'];
    } else {
      throw Exception('Failed to load tournament count');
    }
  }

  Future<int> getWalletCount() async {
    final response = await http.get(Uri.parse('$baseUrl/wallets/count'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['count'];
    } else {
      throw Exception('Failed to load wallet count');
    }
  }

  Future<int> getLeaderboardCount() async {
    final response = await http.get(Uri.parse('$baseUrl/leaderboard/count'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['count'];
    } else {
      throw Exception('Failed to load leaderboard count');
    }
  }

  // WALLETS
  Future<List<dynamic>> getWallets() async {
    final response = await http.get(Uri.parse('$baseUrl/wallets'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load wallets');
    }
  }

  // TRANSACTIONS
  Future<List<dynamic>> getTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load transactions');
    }
  }

  // JOINERS
  Future<List<dynamic>> getJoiners() async {
    final response = await http.get(Uri.parse('$baseUrl/joiners'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load joiners');
    }
  }

  Future<dynamic> createJoiner(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/joiners'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create joiner');
    }
  }

  Future<dynamic> updateJoiner(String id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/joiners/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update joiner');
    }
  }

  Future<void> deleteJoiner(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/joiners/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete joiner');
    }
  }
} 