import 'package:flutter/material.dart';
import 'package:feather_icons/feather_icons.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(FeatherIcons.package, color: Color(0xFFD8B4FE), size: 28),
              SizedBox(width: 12),
              Text(
                'Projects',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD8B4FE),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: _getCrossAxisCount(context),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: _getChildAspectRatio(context),
            children: [
              _buildProjectCard(
                imageUrl: 'lib/assets/quiz.png',
                title: 'Programming Quiz App',
                description:
                'Interactive quiz application testing knowledge of multiple programming languages with score tracking.',
                technologies: ['JavaScript', 'HTML/CSS', 'React'],
                colors: [Colors.blue, Colors.green, Colors.yellow],
              ),
              _buildProjectCard(
                imageUrl: 'lib/assets/quotes.png',
                title: 'Quotes App',
                description:
                'Inspirational quotes application with favorites functionality and daily notifications.',
                technologies: ['Flutter', 'Dart', 'SQLite'],
                colors: [Colors.green, Colors.purple, Colors.grey],
              ),
              _buildProjectCard(
                imageUrl: 'lib/assets/tic_tac_toe.png',
                title: 'Tic Tac Toe App',
                description:
                'Classic game with single-player (AI) and multiplayer modes, built with clean UI and animations.',
                technologies: ['Python', 'Pygame', 'AI'],
                colors: [Colors.blue, Colors.yellow, Colors.red],
              ),
              _buildProjectCard(
                imageUrl: 'lib/assets/snake_ladder.png',
                title: 'Snake and Ladder',
                description:
                'Digital implementation of the classic board game with multiplayer support and custom themes.',
                technologies: ['JavaScript', 'Canvas', 'HTML5'],
                colors: [Colors.indigo, Colors.green, Colors.orange],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 3;
    if (width > 800) return 2;
    return 1;
  }

  static double _getChildAspectRatio(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 0.9;
    if (width > 800) return 0.85;
    return 0.8;
  }

  static Widget _buildProjectCard({
    required String imageUrl,
    required String title,
    required String description,
    required List<String> technologies,
    required List<Color> colors,
  }) {
    return Card(
      color: const Color(0xFF1e293b),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFF334155),
                    child: const Center(
                      child: Icon(
                        FeatherIcons.image,
                        color: Color(0xFF64748b),
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE2E8F0),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Text(
                description,
                style: const TextStyle(
                  color: Color(0xFFCBD5E1),
                  fontSize: 14,
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: List.generate(technologies.length, (index) {
                return Chip(
                  label: Text(
                    technologies[index],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: colors[index].withOpacity(0.8),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
