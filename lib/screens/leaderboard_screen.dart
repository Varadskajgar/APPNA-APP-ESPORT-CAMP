import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/safe_image.dart';
import '../theme.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Global Leaderboard',
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter Dropdown
            _buildFilterDropdown(),
            const SizedBox(height: 16),
            
            // Game Filters
            _buildGameFilters(),
            const SizedBox(height: 24),
            
            // Top 3 Players
            _buildTopPlayers(),
            const SizedBox(height: 24),
            
            // Leaderboard List
            _buildLeaderboardList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: AppGradients.cardGradient,
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
      ),
      child: Row(
        children: [
          Text(
            'All',
            style: GoogleFonts.poppins(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.textSecondary,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildGameFilters() {
    final games = ['All', 'Pubg', 'Cod M', 'Free Fire'];
    
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: games.length,
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            margin: EdgeInsets.only(right: index < games.length - 1 ? 12 : 0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.textTertiary,
                  width: 1,
                ),
              ),
              child: Text(
                games[index],
                style: GoogleFonts.poppins(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopPlayers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildTopPlayerCard(
          'Doveline',
          '569 TF',
          'assets/images/freefire.png',
          2,
          isRising: false,
        ),
        _buildTopPlayerCard(
          'Sinatro',
          '678 TF',
          'assets/images/game1.jpg',
          1,
          isRising: true,
          isChampion: true,
        ),
        _buildTopPlayerCard(
          'Reaper J',
          '489 TF',
          'assets/images/tournament2.jpg',
          3,
          isRising: true,
        ),
      ],
    );
  }

  Widget _buildTopPlayerCard(
    String name,
    String score,
    String image,
    int rank, {
    bool isRising = false,
    bool isChampion = false,
  }) {
    return Column(
      children: [
        if (isChampion)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.emoji_events,
              color: AppColors.gold,
              size: 20,
      ),
          )
        else
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isRising 
                ? AppColors.success.withOpacity(0.2)
                : AppColors.error.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isRising ? Icons.trending_up : Icons.trending_down,
              color: isRising ? AppColors.success : AppColors.error,
              size: 20,
            ),
          ),
        const SizedBox(height: 8),
        CircleAvatar(
          radius: 30,
          backgroundColor: AppColors.primary.withOpacity(0.2),
          child: ClipOval(
            child: SafeImage(
              imagePath: image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          score,
          style: GoogleFonts.poppins(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardList() {
    final players = [
      {'rank': 15, 'name': 'Kraken', 'rating': 267, 'score': 23, 'isHighlighted': true},
      {'rank': 4, 'name': 'Bender', 'rating': 400, 'score': 23, 'isHighlighted': false},
      {'rank': 5, 'name': 'Lynch', 'rating': 388, 'score': 23, 'isHighlighted': false},
      {'rank': 6, 'name': 'Slicer', 'rating': 363, 'score': 23, 'isHighlighted': false},
      {'rank': 7, 'name': 'Bowser', 'rating': 340, 'score': 23, 'isHighlighted': false},
      {'rank': 8, 'name': 'Demented', 'rating': 326, 'score': 23, 'isHighlighted': false},
      {'rank': 9, 'name': 'CupidDust', 'rating': 325, 'score': 23, 'isHighlighted': false},
    ];

    return Column(
      children: players.map((player) => _buildPlayerCard(
        player['rank'] as int,
        player['name'] as String,
        player['rating'] as int,
        player['score'] as int,
        player['isHighlighted'] as bool,
      )).toList(),
    );
  }

  Widget _buildPlayerCard(
    int rank,
    String name,
    int rating,
    int score,
    bool isHighlighted,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: isHighlighted 
          ? AppGradients.primaryGradient
          : AppGradients.cardGradient,
        border: Border.all(
          color: isHighlighted 
            ? AppColors.primary
            : Colors.white.withOpacity(0.08),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isHighlighted 
              ? AppColors.primary.withOpacity(0.3)
              : Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
        child: Row(
          children: [
          // Rank
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isHighlighted 
                ? Colors.white.withOpacity(0.2)
                : AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: GoogleFonts.poppins(
                  color: isHighlighted ? Colors.white : AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Player Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primary.withOpacity(0.2),
            child: Text(
              name[0].toUpperCase(),
              style: GoogleFonts.poppins(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Player Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    color: isHighlighted ? Colors.white : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '$rating Rating',
                  style: GoogleFonts.poppins(
                    color: isHighlighted 
                      ? Colors.white.withOpacity(0.8)
                      : AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          
          // Score
          Row(
            children: [
              Text(
                '$score',
                style: GoogleFonts.poppins(
                  color: isHighlighted ? Colors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.trending_up,
                color: isHighlighted ? Colors.white : AppColors.success,
                size: 16,
              ),
          ],
        ),
        ],
      ),
    );
  }
} 