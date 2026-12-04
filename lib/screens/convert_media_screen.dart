import 'dart:async';
import 'dart:io';

import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../utils/imported_file_display_name.dart';
import '../l10n/app_localizations.dart';
import '../services/media_file_picker_service.dart';
import '../services/convert_video_quality.dart';
import '../services/app_cache_service.dart';
import '../services/media_export_destination_service.dart';
import '../services/persistent_form_preferences.dart';
import '../utils/app_logger.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';

enum _MediaFormat {
  mp3('mp3', 'MP3'),
  aac('m4a', 'AAC (M4A)'),
  m4b('m4b', 'M4B'),
  mp4('mp4', 'MP4'),
  avi('avi', 'AVI'),
  mov('mov', 'MOV'),
  opus('opus', 'Opus'),
  ogg('ogg', 'OGG (Vorbis)'),
  flac('flac', 'FLAC'),
  wav('wav', 'WAV'),
  aiff('aiff', 'AIFF');

  const _MediaFormat(this.extension, this.label);

  final String extension;
  final String label;
}

enum _ConvertDoneAction { saveDocuments, share }

enum _WavBitDepth {
  pcm16('pcm_s16le', '16-bit'),
  pcm24('pcm_s24le', '24-bit'),
  pcm32('pcm_s32le', '32-bit'),
  float32('pcm_f32le', '32-bit float');

  const _WavBitDepth(this.codec, this.label);

  final String codec;
  final String label;

  String localizedLabel(AppLocalizations l10n) =>
      this == _WavBitDepth.float32 ? l10n.convertMediaWavFloat32 : label;
}

class ConvertMediaScreen extends StatefulWidget {
  const ConvertMediaScreen({super.key});

  @override
  State<ConvertMediaScreen> createState() => _ConvertMediaScreenState();
}

class _ConvertMediaScreenState extends State<ConvertMediaScreen> {
  final _inputController = TextEditingController();
  final _imageController = TextEditingController();
  final _bitrateController = TextEditingController(text: '192');
  String _inputPath = '';
  String _imagePath = '';

  _MediaFormat _format = _MediaFormat.mp3;
  ConvertVideoQuality _videoQuality = ConvertVideoQuality.original;
  _WavBitDepth _wavBitDepth = _WavBitDepth.pcm16;
  int _oggQuality = 5;
  int _flacCompression = 5;
  final _preferences = PersistentFormPreferences();
  bool _preferencesLoaded = false;
  int _savedBitrate = 192;
  MediaExportPreference _destination = MediaExportPreference.ask;
  bool _running = false;
  String? _status;

  static const _mediaExtensions = [
    'mp3',
    'm4a',
    'mp4',
    'aac',
    'mkv',
    'avi',
    'mov',
    'm4v',
    'webm',
    'mpg',
    'mpeg',
    'ts',
    'm2ts',
    'mts',
    'wmv',
    'asf',
    'flv',
    'vob',
    '3gp',
    'flac',
    'ogg',
    'opus',
    'wma',
    'aiff',
    'm4b',
    'wav',
  ];

  static const _imageExtensions = [
    'jpg',
    'jpeg',
    'png',
    'webp',
    'bmp',
  ];

  @override
  void initState() {
    super.initState();
    _bitrateController.addListener(_onBitrateChanged);
    unawaited(_loadPreferences());
  }

  Future<void> _loadPreferences() async {
    try {
      final value = await _preferences.loadConverter();
      if (!mounted) return;
      setState(() {
        _format = _MediaFormat.values.byName(value.format);
        _wavBitDepth = _WavBitDepth.values.byName(value.wavBitDepth);
        _savedBitrate = value.bitrate;
        _bitrateController.text = value.bitrate.toString();
        _oggQuality = value.oggQuality;
        _flacCompression = value.flacCompression;
        _destination = value.destination;
        _preferencesLoaded = true;
      });
    } catch (_) {
      await AppLogger.log('Convert media: unable to load preferences');
      if (mounted) setState(() => _preferencesLoaded = true);
    }
  }

  void _onBitrateChanged() {
    if (!_preferencesLoaded) return;
    final value = int.tryParse(_bitrateController.text.trim());
    if (value == null || value < 64 || value > 320) return;
    _savedBitrate = value;
    unawaited(_savePreferences());
  }

  Future<void> _savePreferences() async {
    if (!_preferencesLoaded) return;
    try {
      await _preferences.saveConverter(ConverterPreferences(
        format: _format.name, bitrate: _savedBitrate,
        wavBitDepth: _wavBitDepth.name, oggQuality: _oggQuality,
        flacCompression: _flacCompression, destination: _destination,
      ));
    } catch (_) {
      await AppLogger.log('Convert media: unable to save preferences');
    }
  }

  void _changePreference(VoidCallback change) {
    setState(change);
    unawaited(_savePreferences());
  }

  String _destinationLabel(MediaExportPreference value, AppLocalizations l10n) =>
      switch (value) {
        MediaExportPreference.ask => l10n.exportAskEveryTime,
        MediaExportPreference.documents => l10n.saveInSonarpadDocuments,
        MediaExportPreference.share => l10n.share,
      };

  @override
  void dispose() {
    _inputController.dispose();
    _imageController.dispose();
    _bitrateController.removeListener(_onBitrateChanged);
    _bitrateController.dispose();
    super.dispose();
  }

  Future<void> _pickInput() async {
    final result = await MediaFilePicker.pickFiles(context: context,
      type: FileType.custom,
      allowedExtensions: _mediaExtensions,
      unsupportedFileMessage: (extension) => const {
        'doc', 'docx', 'pdf', 'epub', 'txt', 'rtf', 'odt', 'md', 'html', 'htm',
      }.contains(extension)
          ? AppLocalizations.of(context).convertMediaDocumentAudiobookHint
          : null,
    );
    final path =
        result == null || result.files.isEmpty ? null : result.files.first.path;
    if (path == null || path.isEmpty) return;

    setState(() {
      _inputPath = path;
      _inputController.text = importedFileDisplayName(path);
    });
  }

  Future<void> _pickImage() async {
    final result = await MediaFilePicker.pickFiles(context: context,
      type: FileType.custom,
      allowedExtensions: _imageExtensions,
    );
    final path =
        result == null || result.files.isEmpty ? null : result.files.first.path;
    if (path == null || path.isEmpty) return;
    setState(() {
      _imagePath = path;
      _imageController.text = importedFileDisplayName(path);
    });
  }

  Future<void> _convert() async {
    final l10n = AppLocalizations.of(context);
    final input = _inputPath;

    if (input.isEmpty) {
      _showSnack(l10n.convertMediaNoInput);
      return;
    }
    if (!await File(input).exists()) {
      _showSnack(l10n.fileInaccessible(importedFileDisplayName(input)));
      return;
    }
    if (_requiresImage(input)) {
      final image = _imagePath;
      if (image.isEmpty) {
        _showSnack(l10n.convertMediaNoImage);
        return;
      }
      if (!await File(image).exists()) {
        _showSnack(l10n.fileInaccessible(importedFileDisplayName(image)));
        return;
      }
    }

    final bitrate = int.tryParse(_bitrateController.text.trim());
    if (_usesBitrate(_format) &&
        (bitrate == null || bitrate < 64 || bitrate > 320)) {
      _showSnack(l10n.convertMediaInvalidBitrate);
      return;
    }

    setState(() {
      _running = true;
      _status = l10n.convertMediaRunning;
    });

    String? stagedOutput;
    try {
      final outputPath = await _createStagedOutputPath(input);
      stagedOutput = outputPath;
      await _runWithProgressDialog(l10n, () async {
        final copyVideo = _isVideoFormat(_format) && _isVideoInput(input) &&
            _videoQuality == ConvertVideoQuality.original;
        List<String> arguments(bool copy) =>
            _buildArguments(input, outputPath, bitrate ?? 192, copyVideo: copy);
        await AppLogger.log(
          'Convert media: start input="$input" output="$outputPath" '
          'format=${_format.label} bitrate=${bitrate ?? 192} '
          'wavBitDepth=${_format == _MediaFormat.wav ? _wavBitDepth.label : ''} '
          'image="${_requiresImage(input) ? _imagePath : ''}" '
          'args=${arguments(copyVideo).map(_quoteLogArg).join(' ')}',
        );
        final session = await convertMediaWithVideoQuality(
          input: input, output: outputPath, copyVideo: copyVideo, arguments: arguments,
        );
        final returnCode = await session.getReturnCode();
        final logs = await session.getAllLogsAsString() ?? '';
        if (!ReturnCode.isSuccess(returnCode)) {
          await AppLogger.log(
            'Convert media: failed returnCode=${returnCode?.getValue()} '
            'output="$outputPath" logs="${_compactLog(logs)}"',
          );
          throw logs.trim().isEmpty ? returnCode?.getValue() ?? 'FFmpeg' : logs;
        }

        final outputFile = File(outputPath);
        final exists = await outputFile.exists();
        final length = exists ? await outputFile.length() : 0;
        await AppLogger.log(
          'Convert media: completed output="$outputPath" exists=$exists bytes=$length '
          'returnCode=${returnCode?.getValue()}',
        );
        if (!exists || length <= 0) {
          throw FileSystemException(
            'Generated converted media is missing or empty',
            outputPath,
          );
        }
      });
      if (!mounted) return;
      setState(() {
        _running = false;
        _status = l10n.mediaProcessingCompleted;
      });
      await _showDoneDialog(outputPath);
      stagedOutput = null;
    } catch (error) {
      await AppLogger.log('Convert media: error $error');
      if (!mounted) return;
      setState(() => _status = l10n.convertMediaReady);
      _showSnack(l10n.convertMediaFailed(l10n.technicalErrorGeneric));
    } finally {
      if (stagedOutput != null) {
        await _cleanupStagedOutput(stagedOutput);
      }
      if (mounted) setState(() => _running = false);
    }
  }

  Future<void> _runWithProgressDialog(
    AppLocalizations l10n,
    Future<void> Function() task,
  ) async {
    final taskFuture = task();
    var closeAttached = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        void closeDialog() {
          if (!dialogContext.mounted) return;
          Navigator.of(dialogContext).pop();
        }

        if (!closeAttached) {
          closeAttached = true;
          taskFuture.then(
            (_) => closeDialog(),
            onError: (error, stackTrace) => closeDialog(),
          );
        }

        return PopScope(
          canPop: false,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.convertMediaRunning),
                const SizedBox(height: 16),
                const LinearProgressIndicator(),
              ],
            ),
          ),
        );
      },
    );

    await taskFuture;
  }

  String _quoteLogArg(String value) {
    if (!value.contains(' ')) return value;
    return '"${value.replaceAll('"', r'\"')}"';
  }

  String _compactLog(String value) {
    final compact = value.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (compact.length <= 1200) return compact;
    return '${compact.substring(0, 1200)}...';
  }

  Future<void> _showDoneDialog(String filePath) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final destinationService = MediaExportDestinationService();

    var automaticAction = switch (_destination) {
      MediaExportPreference.ask => null,
      MediaExportPreference.documents => _ConvertDoneAction.saveDocuments,
      MediaExportPreference.share => _ConvertDoneAction.share,
    };
    while (true) {
      if (!mounted) return;
      // If an automatic export fails, let the user choose a different destination.
      final action = automaticAction ?? await showDialog<_ConvertDoneAction>(
        context: context,
        barrierDismissible: false,
        builder: (context) => PopScope(
          canPop: false,
          child: AlertDialog(
            content: Text(l10n.mediaProcessingCompleted),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(context, _ConvertDoneAction.share),
                child: Text(l10n.share),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(
                  context,
                  _ConvertDoneAction.saveDocuments,
                ),
                child: Text(l10n.saveInSonarpadDocuments),
              ),
            ],
          ),
        ),
      );

      automaticAction = null;
      if (!mounted) return;
      if (action == null) continue;
      if (action == _ConvertDoneAction.share) {
        try {
          final shared = await SharePlus.instance.share(
            ShareParams(
              files: [XFile(filePath)],
              text: importedFileDisplayName(filePath),
            ),
          );
          if (shared.status == ShareResultStatus.dismissed) continue;
          await _cleanupStagedOutput(filePath);
          return;
        } catch (error) {
          await AppLogger.log('Convert media: share failed error=$error');
          if (mounted) _showSnack(l10n.technicalErrorGeneric);
          continue;
        }
      }

      try {
        await destinationService.saveInSonarpadDocuments(
          filePath,
          originalName: importedFileDisplayName(filePath),
        );
        if (mounted) _showSnack(l10n.exportSavedInSonarpad);
        await _cleanupStagedOutput(filePath);
        return;
      } catch (error) {
        await AppLogger.log(
          'Convert media: save in Sonarpad Documents failed error=$error',
        );
        if (mounted) _showSnack(l10n.technicalErrorGeneric);
      }
    }
  }

  Future<String> _createStagedOutputPath(String inputPath) async {
    final mediaExportsDir = await AppCacheService.directory(
      AppCacheService.mediaExportsFolder,
    );
    final operationDir = Directory(
      p.join(
        mediaExportsDir.path,
        'convert_${DateTime.now().microsecondsSinceEpoch}',
      ),
    );
    await operationDir.create(recursive: true);
    return _buildOutputPath(inputPath, operationDir.path);
  }

  Future<void> _cleanupStagedOutput(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) await file.delete();
      final parent = file.parent;
      if (await parent.exists()) await parent.delete(recursive: true);
    } catch (error) {
      await AppLogger.log(
        'Convert media: staged output cleanup failed path="$filePath" error=$error',
      );
    }
  }

  List<String> _buildArguments(
    String input,
    String output,
    int bitrate, {
    required bool copyVideo,
  }) {
    final audioInputToVideo = _isVideoFormat(_format) && !_isVideoInput(input);
    final coverPath = audioInputToVideo ? _imagePath : null;

    return [
      '-y',
      if (coverPath != null) ...[
        '-loop',
        '1',
        '-i',
        coverPath,
      ],
      '-i',
      input,
      if (coverPath != null) ...[
        '-map',
        '0:v:0',
        '-map',
        '1:a:0',
      ],
      if (_audioOnly(_format)) '-vn',
      ..._codecArguments(bitrate, input, copyVideo),
      if (coverPath != null) ...[
        '-shortest',
        '-pix_fmt',
        'yuv420p',
      ],
      output,
    ];
  }

  List<String> _codecArguments(int bitrate, String input, bool copyVideo) {
    return switch (_format) {
      _MediaFormat.mp3 => ['-c:a', 'libmp3lame', '-b:a', '${bitrate}k'],
      _MediaFormat.aac || _MediaFormat.m4b => [
          '-c:a',
          'aac',
          '-b:a',
          '${bitrate}k',
        ],
      _MediaFormat.mp4 || _MediaFormat.mov || _MediaFormat.avi => [
          ..._videoQuality.videoArguments(
            copy: copyVideo,
            stillImage: _format != _MediaFormat.avi && !_isVideoInput(input),
          ),
          '-c:a', _format == _MediaFormat.avi ? 'libmp3lame' : 'aac',
          '-b:a', '${bitrate}k',
        ],
      _MediaFormat.opus => ['-c:a', 'libopus', '-b:a', '${bitrate}k'],
      _MediaFormat.ogg => ['-c:a', 'libvorbis', '-q:a', '$_oggQuality'],
      _MediaFormat.flac => [
          '-c:a',
          'flac',
          '-compression_level',
          '$_flacCompression',
        ],
      _MediaFormat.wav => ['-c:a', _wavBitDepth.codec],
      _MediaFormat.aiff => ['-c:a', 'pcm_s16le'],
    };
  }

  bool _usesBitrate(_MediaFormat format) {
    return switch (format) {
      _MediaFormat.mp3 ||
      _MediaFormat.aac ||
      _MediaFormat.m4b ||
      _MediaFormat.mp4 ||
      _MediaFormat.avi ||
      _MediaFormat.mov ||
      _MediaFormat.opus =>
        true,
      _ => false,
    };
  }

  bool _audioOnly(_MediaFormat format) {
    return switch (format) {
      _MediaFormat.mp4 || _MediaFormat.avi || _MediaFormat.mov => false,
      _ => true,
    };
  }

  bool _isVideoFormat(_MediaFormat format) {
    return switch (format) {
      _MediaFormat.mp4 || _MediaFormat.avi || _MediaFormat.mov => true,
      _ => false,
    };
  }

  bool _isVideoInput(String inputPath) {
    final extension =
        p.extension(inputPath).toLowerCase().replaceFirst('.', '');
    return const {
      'mp4',
      'avi',
      'mov',
      'mkv',
      'm4v',
      'webm',
      'mpg',
      'mpeg',
      'ts',
      'm2ts',
      'mts',
      'wmv',
      'asf',
      'flv',
      'vob',
      '3gp',
    }.contains(extension);
  }

  bool _requiresImage(String inputPath) =>
      _isVideoFormat(_format) &&
      inputPath.isNotEmpty &&
      !_isVideoInput(inputPath);

  bool get _canConvert {
    if (_running) return false;
    if (_requiresImage(_inputPath) && _imagePath.isEmpty) {
      return false;
    }
    return true;
  }

  String _buildOutputPath(String inputPath, String outputDirectory) {
    final stem = p.basenameWithoutExtension(importedFileDisplayName(inputPath));
    return p.join(outputDirectory, '${stem}_converted.${_format.extension}');
  }

  Future<void> _onFormatChanged(_MediaFormat? value) async {
    if (value == null) return;
    _changePreference(() {
      _format = value;
      if (_format == _MediaFormat.opus &&
          (_bitrateController.text.trim().isEmpty ||
              _bitrateController.text.trim() == '192')) {
        _bitrateController.text = '160';
      } else if (_format != _MediaFormat.opus &&
          _bitrateController.text.trim() == '160') {
        _bitrateController.text = '192';
      }
    });
  }

  void _showSnack(String message) {
        showStatusMessage(context, message);
  }

  Widget _buildSharedAccessibleConvertForm(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[
      AccessibleListRow(
        id: 'input',
        title: l10n.convertMediaInput,
        subtitle: _inputController.text.isEmpty ? null : _inputController.text,
        enabled: !_running,
      ),
      if (_requiresImage(_inputPath))
        AccessibleListRow(
          id: 'image',
          title: l10n.convertMediaImage,
          subtitle: _imageController.text.isEmpty ? null : _imageController.text,
          enabled: !_running,
        ),
      AccessibleListRow(
        id: 'format',
        title: l10n.convertMediaFormat,
        kind: 'picker',
        value: _format.name,
        enabled: !_running,
        options: [
          for (final format in _MediaFormat.values)
            AccessibleOption(value: format.name, label: format.label),
        ],
      ),
      if (_isVideoFormat(_format))
        AccessibleListRow(
          id: 'videoQuality', title: l10n.convertMediaVideoQuality, kind: 'picker',
          enabled: !_running, value: _videoQuality.name,
          options: [for (final q in ConvertVideoQuality.values)
            AccessibleOption(value: q.name, label: q.label(l10n.convertMediaOriginalQuality))],
        ),
      if (_usesBitrate(_format))
        AccessibleListRow(
          id: 'bitrate',
          title: l10n.convertMediaBitrate,
          kind: 'textField',
          value: _bitrateController.text,
          enabled: !_running,
        )
      else if (_format == _MediaFormat.ogg)
        AccessibleListRow(
          id: 'ogg',
          title: l10n.convertMediaOggQuality,
          kind: 'picker',
          value: _oggQuality.toString(),
          enabled: !_running,
          options: [for (var i = 0; i <= 10; i++) AccessibleOption(value: i, label: 'q$i')],
        )
      else if (_format == _MediaFormat.flac)
        AccessibleListRow(
          id: 'flac',
          title: l10n.convertMediaFlacCompression,
          kind: 'picker',
          value: _flacCompression.toString(),
          enabled: !_running,
          options: [for (var i = 0; i <= 12; i++) AccessibleOption(value: i, label: '$i')],
        )
      else if (_format == _MediaFormat.wav)
        AccessibleListRow(
          id: 'wav',
          title: l10n.convertMediaWavBitDepth,
          kind: 'picker',
          value: _wavBitDepth.name,
          enabled: !_running,
          options: [
            for (final value in _WavBitDepth.values)
              AccessibleOption(value: value.name, label: value.localizedLabel(l10n)),
          ],
        ),
      AccessibleListRow(
        id: 'destination', title: l10n.convertMediaDestination,
        kind: 'picker', value: _destination.name, enabled: !_running,
        options: [for (final value in MediaExportPreference.values)
          AccessibleOption(value: value.name, label: _destinationLabel(value, l10n))],
      ),
      AccessibleListRow(id: 'status', kind: 'text', title: _status ?? l10n.convertMediaReady),
      AccessibleListRow(
        id: 'convert',
        title: l10n.convertMediaButton,
        kind: 'button',
        enabled: _canConvert,
      ),
    ];

    return UniversalAccessibleList(
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        if (event.id == 'input' && event.type == 'activate') {
          await _pickInput();
        } else if (event.id == 'image' && event.type == 'activate') {
          await _pickImage();
        } else if (event.id == 'format' && event.type == 'picker') {
          final name = event.value?.toString();
          final found = _MediaFormat.values.where((value) => value.name == name);
          if (found.isNotEmpty) await _onFormatChanged(found.first);
        } else if (event.id == 'videoQuality' && event.type == 'picker') {
          final quality = ConvertVideoQuality.values.where((q) => q.name == event.value).firstOrNull;
          if (quality != null) setState(() => _videoQuality = quality);
        } else if (event.id == 'bitrate' && event.type == 'textChanged') {
          _bitrateController.text = event.value?.toString() ?? '';
        } else if (event.id == 'ogg' && event.type == 'picker') {
          final value = event.value is num ? (event.value as num).toInt() : int.tryParse(event.value?.toString() ?? '');
          if (value != null) _changePreference(() => _oggQuality = value);
        } else if (event.id == 'flac' && event.type == 'picker') {
          final value = event.value is num ? (event.value as num).toInt() : int.tryParse(event.value?.toString() ?? '');
          if (value != null) _changePreference(() => _flacCompression = value);
        } else if (event.id == 'wav' && event.type == 'picker') {
          final name = event.value?.toString();
          final found = _WavBitDepth.values.where((value) => value.name == name);
          if (found.isNotEmpty) _changePreference(() => _wavBitDepth = found.first);
        } else if (event.id == 'destination' && event.type == 'picker') {
          final values = MediaExportPreference.values.where(
            (value) => value.name == event.value?.toString());
          if (values.isNotEmpty) _changePreference(() => _destination = values.first);
        } else if (event.id == 'convert' && event.type == 'activate' && _canConvert) {
          await _convert();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.convertMediaTitle)),
      body: SafeArea(
        child: !_preferencesLoaded
            ? const Center(child: CircularProgressIndicator())
            : useSharedAccessibleViewModel
            ? _buildSharedAccessibleConvertForm(l10n)
            : ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _inputController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: l10n.convertMediaInput,
                suffixIcon: IconButton(
                  tooltip: l10n.convertMediaBrowse,
                  onPressed: _running ? null : _pickInput,
                  icon: const Icon(Icons.folder_open),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_requiresImage(_inputPath)) ...[
              TextField(
                controller: _imageController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: l10n.convertMediaImage,
                  suffixIcon: IconButton(
                    tooltip: l10n.convertMediaBrowse,
                    onPressed: _running ? null : _pickImage,
                    icon: const Icon(Icons.image),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            DropdownButtonFormField<_MediaFormat>(
              initialValue: _format,
              decoration: InputDecoration(labelText: l10n.convertMediaFormat),
              items: _MediaFormat.values
                  .map(
                    (format) => DropdownMenuItem(
                      value: format,
                      child: Text(format.label),
                    ),
                  )
                  .toList(),
              onChanged: _running ? null : _onFormatChanged,
            ),
            const SizedBox(height: 12),
            if (_isVideoFormat(_format)) ...[
              DropdownButtonFormField<ConvertVideoQuality>(
                initialValue: _videoQuality,
                decoration: InputDecoration(labelText: l10n.convertMediaVideoQuality),
                items: [for (final q in ConvertVideoQuality.values)
                  DropdownMenuItem(value: q, child: Text(q.label(l10n.convertMediaOriginalQuality)))],
                onChanged: _running ? null : (value) {
                  if (value != null) setState(() => _videoQuality = value);
                },
              ),
              const SizedBox(height: 12),
            ],
            if (_usesBitrate(_format))
              TextFormField(
                controller: _bitrateController,
                decoration: InputDecoration(
                  labelText: l10n.convertMediaBitrate,
                ),
                keyboardType: TextInputType.number,
                enabled: !_running,
              )
            else if (_format == _MediaFormat.ogg)
              DropdownButtonFormField<int>(
                initialValue: _oggQuality,
                decoration: InputDecoration(
                  labelText: l10n.convertMediaOggQuality,
                ),
                items: List.generate(11, (index) => index)
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text('q$value'),
                      ),
                    )
                    .toList(),
                onChanged: _running
                    ? null
                    : (value) => _changePreference(() => _oggQuality = value ?? 5),
              )
            else if (_format == _MediaFormat.flac)
              DropdownButtonFormField<int>(
                initialValue: _flacCompression,
                decoration: InputDecoration(
                  labelText: l10n.convertMediaFlacCompression,
                ),
                items: List.generate(13, (index) => index)
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text('$value'),
                      ),
                    )
                    .toList(),
                onChanged: _running
                    ? null
                    : (value) => _changePreference(() => _flacCompression = value ?? 5),
              )
            else if (_format == _MediaFormat.wav)
              DropdownButtonFormField<_WavBitDepth>(
                initialValue: _wavBitDepth,
                decoration: InputDecoration(
                  labelText: l10n.convertMediaWavBitDepth,
                ),
                items: _WavBitDepth.values
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text(value.localizedLabel(l10n)),
                      ),
                    )
                    .toList(),
                onChanged: _running
                    ? null
                    : (value) => _changePreference(
                          () => _wavBitDepth = value ?? _WavBitDepth.pcm16,
                        ),
              ),
            const SizedBox(height: 16),
            DropdownButtonFormField<MediaExportPreference>(
              initialValue: _destination,
              decoration: InputDecoration(labelText: l10n.convertMediaDestination),
              items: [for (final value in MediaExportPreference.values)
                DropdownMenuItem(value: value, child: Text(_destinationLabel(value, l10n)))],
              onChanged: _running ? null : (value) {
                if (value != null) _changePreference(() => _destination = value);
              },
            ),
            const SizedBox(height: 16),
            Text(_status ?? l10n.convertMediaReady),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _canConvert ? _convert : null,
              icon: const Icon(Icons.sync),
              label: Text(l10n.convertMediaButton),
            ),
          ],
        ),
      ),
    );
  }
}
