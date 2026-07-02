import 'package:cine_spot/core/di/injection_container.dart';
import 'package:cine_spot/features/language/presentation/bloc/language_bloc.dart';
import 'package:cine_spot/features/language/presentation/bloc/language_state.dart';
import 'package:cine_spot/features/person/presentation/bloc/person_bloc.dart';
import 'package:cine_spot/features/person/presentation/widgets/person_biography_section.dart';
import 'package:cine_spot/features/person/presentation/widgets/person_header.dart';
import 'package:cine_spot/features/person/presentation/widgets/person_known_for_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Shown when the user taps on a cast member / character anywhere in the
/// app (movie details, tv show details, season, episode, ...).
class PersonDetailsScreen extends StatelessWidget {
  final int personId;

  const PersonDetailsScreen({super.key, required this.personId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final languageBloc = context.read<LanguageBloc>();
        final currentLanguage = (languageBloc.state is LanguageLoaded)
            ? (languageBloc.state as LanguageLoaded).language.code
            : 'en';

        return sl<PersonBloc>()
          ..add(LoadPersonDetails(personId, language: currentLanguage))
          ..add(LoadPersonKnownFor(personId, language: currentLanguage));
      },
      child: const PersonDetailsView(),
    );
  }
}

class PersonDetailsView extends StatelessWidget {
  const PersonDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Character')),
      body: BlocBuilder<PersonBloc, PersonState>(
        buildWhen: (previous, current) =>
            previous.detailsStatus != current.detailsStatus,
        builder: (context, state) {
          if (state.detailsStatus == PersonDetailsStatus.loading ||
              state.detailsStatus == PersonDetailsStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.detailsStatus == PersonDetailsStatus.error) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 60, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      state.detailsError ?? 'Failed to load this person.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final person = state.personDetails;
          if (person == null) return const SizedBox.shrink();

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PersonHeader(person: person),
                const SizedBox(height: 12),
                if (person.biography != null && person.biography!.isNotEmpty)
                  PersonBiographySection(biography: person.biography!),
                const SizedBox(height: 20),
                const PersonKnownForSection(),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }
}
