import 'package:cached_network_image/cached_network_image.dart';
import 'package:cine_spot/core/network/tmdb_image_helper.dart';
import 'package:cine_spot/features/person/domain/entities/person_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PersonHeader extends StatelessWidget {
  final PersonDetailsEntity person;

  const PersonHeader({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: person.profilePath != null
                ? CachedNetworkImage(
                    imageUrl: TMDBImageHelper.getProfile(
                      person.profilePath!,
                      ProfileSize.w185,
                    ),
                    height: 180,
                    width: 130,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: isDark
                          ? const Color(0xFF1F1F1F)
                          : const Color(0xFFE0E0E0),
                      highlightColor: isDark
                          ? const Color(0xFF4A4A4A)
                          : const Color(0xFFF5F5F5),
                      child: Container(height: 180, width: 130, color: Colors.white),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 180,
                      width: 130,
                      color: isDark ? Colors.grey[800] : Colors.grey[300],
                      child: const Icon(Icons.person, size: 50, color: Colors.grey),
                    ),
                  )
                : Container(
                    height: 180,
                    width: 130,
                    color: isDark ? Colors.grey[800] : Colors.grey[300],
                    child: const Icon(Icons.person, size: 50, color: Colors.grey),
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                if (person.knownForDepartment.isNotEmpty)
                  _InfoRow(
                    label: 'Known For',
                    value: person.knownForDepartment,
                    isDark: isDark,
                  ),
                if (person.birthday != null)
                  _InfoRow(
                    label: 'Birthday',
                    value: person.birthday!,
                    isDark: isDark,
                  ),
                if (person.deathday != null)
                  _InfoRow(
                    label: 'Died',
                    value: person.deathday!,
                    isDark: isDark,
                  ),
                if (person.placeOfBirth != null &&
                    person.placeOfBirth!.isNotEmpty)
                  _InfoRow(
                    label: 'Place of Birth',
                    value: person.placeOfBirth!,
                    isDark: isDark,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
