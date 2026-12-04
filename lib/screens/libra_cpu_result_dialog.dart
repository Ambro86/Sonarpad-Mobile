import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

Future<int?> showLibraCpuResults(
  BuildContext context,
  Map<int, int> meanMsByThreads,
  int current,
) {
  final l10n = AppLocalizations.of(context);
  final seconds = NumberFormat('0.00', l10n.localeName);
  return showDialog<int>(
    context: context,
    barrierDismissible: false,
    builder: (context) => SimpleDialog(
      title: Text(l10n.libraCpuChoose),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Text(l10n.libraCpuTestDone),
        ),
        for (final entry in meanMsByThreads.entries)
          Semantics(
            selected: entry.key == current,
            child: SimpleDialogOption(
              onPressed: () => Navigator.pop(context, entry.key),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.libraCpuResult(
                        entry.key,
                        seconds.format(entry.value / 1000),
                      ),
                    ),
                  ),
                  if (entry.key == current) const Icon(Icons.check),
                ],
              ),
            ),
          ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ],
    ),
  );
}
