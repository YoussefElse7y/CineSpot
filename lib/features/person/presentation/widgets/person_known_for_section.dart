import 'package:cached_network_image/cached_network_image.dart';
import 'package:cine_spot/core/network/tmdb_image_helper.dart';
import 'package:cine_spot/core/routing/routes.dart';
import 'package:cine_spot/features/person/domain/entities/person_credit_entity.dart';
import 'package:cine_spot/features/person/presentation/bloc/person_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class PersonKnownForSection extends StatelessWidget {
  const PersonKnownForSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<PersonBloc, PersonState>(
      buildWhen: (previous, current) =>
          previous.knownForStatus != current.knownForStatus,
      builder: (context, state) {
        if (state.knownForStatus == PersonKnownForStatus.loading) {
          return const SizedBox(
            height: 220,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.knownForStatus == PersonKnownForStatus.error) {
          return const SizedBox.shrink();
        }

        final credits = state.knownFor ?? [];
        // Only keep credits that actually have a poster to show.
        final displayCredits = credits
            .where((c) => c.posterPath != null)
            .take(20)
            .toList();

        if (state.knownForStatus == PersonKnownForStatus.loaded &&
            displayCredits.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Known For',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: displayCredits.length,
                  itemBuilder: (context, index) {
                    final credit = displayCredits[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _KnownForCard(credit: credit, isDark: isDark),
                    );
                  },
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _KnownForCard extends StatelessWidget {
  final PersonCreditEntity credit;
  final bool isDark;

  const _KnownForCard({required this.credit, required this.isDark});

  void _onTap(BuildContext context) {
    final route = credit.mediaType == 'tv'
        ? Routes.tvShowDetailsScreen
        : Routes.movieDetailsScreen;
    Navigator.pushNamed(context, route, arguments: credit.id);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _onTap(context),
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: TMDBImageHelper.getPoster(
                  credit.posterPath!,
                  PosterSize.w185,
                ),
                height: 170,
                width: 120,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: isDark
                      ? const Color(0xFF1F1F1F)
                      : const Color(0xFFE0E0E0),
                  highlightColor: isDark
                      ? const Color(0xFF4A4A4A)
                      : const Color(0xFFF5F5F5),
                  child: Container(height: 170, width: 120, color: Colors.white),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 170,
                  width: 120,
                  color: isDark ? Colors.grey[800] : Colors.grey[300],
                  child: const Icon(Icons.movie, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              credit.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            if (credit.character != null && credit.character!.isNotEmpty)
              Text(
                'as ${credit.character}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
