import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/recording_feature_access.dart';
import 'universal_accessible_view.dart';

/// Check named routes before mounting a player or starting a search.
class OnlineMediaAccess extends StatefulWidget {
  const OnlineMediaAccess({super.key, required this.child});

  final Widget child;

  @override
  State<OnlineMediaAccess> createState() => _OnlineMediaAccessState();
}

class _OnlineMediaAccessState extends State<OnlineMediaAccess> {
  late final _access = RecordingFeatureAccess.isUnlocked();

  @override
  Widget build(BuildContext context) {
    if (!RecordingFeatureAccess.requiresOnlineMediaCode) return widget.child;
    return FutureBuilder<bool>(
      future: _access,
      builder: (context, snapshot) {
        if (snapshot.data == true) return widget.child;
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox.shrink();
        }
        final l10n = AppLocalizations.of(context);
        return Scaffold(
          appBar: SonarpadAppBar(title: Text(l10n.settingsSecretCode)),
          body: Center(child: Text(l10n.sonarpadCodeInvalidMessage)),
        );
      },
    );
  }
}
