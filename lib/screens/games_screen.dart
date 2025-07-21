import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/safe_image.dart';
import '../theme.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdmin = Provider.of<UserRoleProvider>(context).isAdmin;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Custom App Bar
          SliverAppBar(
            expandedHeight: 100,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.surface,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppGradients.cardGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.primary.withOpacity(0.2),
                          child: const Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
              const SizedBox(width: 12),
              Expanded(
                          child: Text(
                            'Games',
                            style: GoogleFonts.poppins(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.search,
                            color: AppColors.primary,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Popular Games Section
                _buildSectionHeader('Popular Games'),
                const SizedBox(height: 16),
                _buildPopularGames(),
          const SizedBox(height: 24),
                
                // All Games Section
                _buildSectionHeader('All Games'),
                const SizedBox(height: 16),
                _buildAllGames(),
              ]),
            ),
          ),
        ],
      ),
                    bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/tournaments');
              break;
            case 1:
              // Already on games
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/clubs');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/wallet');
              break;
            case 4:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
        isAdmin: isAdmin,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 20,
      ),
    );
  }

  Widget _buildPopularGames() {
    final popularGames = [
      {'name': 'PUBG Mobile', 'players': '2.5M', 'image': 'assets/images/freefire.png'},
      {'name': 'Free Fire', 'players': '1.8M', 'image': 'assets/images/game1.jpg'},
      {'name': 'Call of Duty', 'players': '1.2M', 'image': 'assets/images/tournament2.jpg'},
      {'name': 'Fortnite', 'players': '900K', 'image': 'assets/images/freefire.png'},
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: popularGames.length,
        itemBuilder: (context, index) {
          final game = popularGames[index];
          return Container(
            width: 160,
            margin: EdgeInsets.only(right: index < popularGames.length - 1 ? 16 : 0),
            child: _buildGameCard(
              game['name']!,
              game['players']!,
              game['image']!,
              isPopular: true,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAllGames() {
    final allGames = [
      {'name': 'PUBG Mobile', 'category': 'Battle Royale', 'players': '2.5M', 'image': 'assets/images/freefire.png'},
      {'name': 'Free Fire', 'category': 'Battle Royale', 'players': '1.8M', 'image': 'assets/images/game1.jpg'},
      {'name': 'Call of Duty', 'category': 'FPS', 'players': '1.2M', 'image': 'assets/images/tournament2.jpg'},
      {'name': 'Fortnite', 'category': 'Battle Royale', 'players': '900K', 'image': 'assets/images/freefire.png'},
      {'name': 'Valorant', 'category': 'FPS', 'players': '800K', 'image': 'assets/images/game1.jpg'},
      {'name': 'League of Legends', 'category': 'MOBA', 'players': '1.5M', 'image': 'assets/images/tournament2.jpg'},
    ];

    return Column(
      children: allGames.map((game) => Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: _buildGameListCard(
          game['name']!,
          game['category']!,
          game['players']!,
          game['image']!,
        ),
      )).toList(),
    );
  }

  Widget _buildGameCard(String name, String players, String image, {bool isPopular = false}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: AppGradients.cardGradient,
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          SafeImage(
            imagePath: image,
            width: double.infinity,
            height: double.infinity,
            borderRadius: BorderRadius.circular(18),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.people,
                      color: Colors.white70,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      players,
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isPopular)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'HOT',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGameListCard(String name, String category, String players, String image) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: AppGradients.cardGradient,
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Game Image
          SafeImage(
            imagePath: image,
            width: 60,
            height: 60,
            borderRadius: BorderRadius.circular(12),
          ),
          const SizedBox(width: 16),
          
          // Game Info
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category,
                  style: GoogleFonts.poppins(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.people,
                      color: AppColors.textSecondary,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$players players',
                      style: GoogleFonts.poppins(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Action Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: AppGradients.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Play',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
} 