import 'package:flutter/material.dart';

import '../../core/constants/tmdb_endpoints.dart';
import '../../core/theme/reelplay_theme.dart';
import '../../model/movie_summary.dart';
import 'tmdb_image.dart';

class MoviePosterCard extends StatelessWidget {
  final MovieSummary movie;
  final VoidCallback onTap;
  final double width;
  final double height;

  const MoviePosterCard({
    super.key,
    required this.movie,
    required this.onTap,
    this.width = 136,
    this.height = 204,
  });

  @override
  Widget build(BuildContext context) {
    final posterUrl = TmdbEndpoints.posterUrl(movie.posterPath);

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: width,
                  height: height,
                  margin: const EdgeInsets.only(left: 3, top: 3),
                  decoration: BoxDecoration(
                    color: ReelPlayTheme.accentGold,
                    border: Border.all(
                      color: ReelPlayTheme.accentGold,
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x55000000),
                        blurRadius: 5,
                        offset: Offset(3, 4),
                      ),
                    ],
                  ),
                  child: TmdbImage(
                    imageUrl: posterUrl,
                    width: width - 7,
                    height: height - 7,
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                Positioned(
                  left: 3,
                  top: 3,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 3,
                    ),
                    color: ReelPlayTheme.primaryRed,
                    child: const Text(
                      'RENTAL',
                      style: TextStyle(
                        color: ReelPlayTheme.textPrimary,
                        fontFamily: 'serif',
                        fontSize: 7,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: ReelPlayTheme.accentCoral,
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: ReelPlayTheme.primaryRed,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: ReelPlayTheme.primaryRed,
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: const TextStyle(
                            color: ReelPlayTheme.primaryRed,
                            fontSize: 11,
                            fontFamily: 'serif',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontFamily: 'serif',
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              movie.releaseYear,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
