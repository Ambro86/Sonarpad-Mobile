import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../tts/libra_model.dart';
import '../utils/app_logger.dart';

Future<bool>? _currentPrompt;

Future<bool> ensureLibraVoices(BuildContext context) =>
    _currentPrompt ??= _prompt(context).whenComplete(() {
      _currentPrompt = null;
    });

Future<bool> _prompt(BuildContext context) async {
  if (await LibraModel.ready()) return true;
  if (!context.mounted) return false;
  return await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => const _DownloadDialog(),
      ) ??
      false;
}

class _DownloadDialog extends StatefulWidget {
  const _DownloadDialog();
  @override
  State<_DownloadDialog> createState() => _DownloadState();
}

class _DownloadState extends State<_DownloadDialog> {
  LibraInstall? _install;
  int _percentage = 0;
  bool _failed = false;
  bool _cancelled = false;
  @override
  void dispose() {
    _install?.cancel();
    super.dispose();
  }

  Future<void> _download() async {
    final job = LibraInstall();
    setState(() {
      _install = job;
      _percentage = 0;
      _failed = false;
    });
    try {
      await job.run((value) {
        final percent = (100 * value).floor();
        if (mounted && percent != _percentage) {
          setState(() => _percentage = percent);
        }
      });
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!_cancelled) {
        await AppLogger.log('Libra model installation failed: $e');
      }
      if (!mounted) return;
      if (_cancelled) {
        Navigator.of(context).pop(false);
      } else {
        setState(() {
          _install = null;
          _failed = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final percent = NumberFormat.percentPattern(
      l.localeName,
    ).format(_percentage / 100);
    return PopScope(
      canPop: _install == null,
      child: AlertDialog(
        title: Text(l.libraTtsName),
        content: _install == null
            ? Text(_failed ? l.technicalErrorGeneric : l.libraDownloadPrompt)
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LinearProgressIndicator(
                    value: _percentage / 100,
                    semanticsLabel: l.download,
                    semanticsValue: percent,
                  ),
                  ExcludeSemantics(child: Text(percent)),
                ],
              ),
        actions: [
          TextButton(
            onPressed: () {
              if (_install == null) {
                Navigator.of(context).pop(false);
              } else {
                _cancelled = true;
                _install!.cancel();
              }
            },
            child: Text(l.cancel),
          ),
          if (_install == null)
            TextButton(
              onPressed: _download,
              child: Text(_failed ? l.retry : l.download),
            ),
        ],
      ),
    );
  }
}
