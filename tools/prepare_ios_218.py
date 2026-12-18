"""Prepare the 0.5.6 iOS checkout before Flutter generates localizations.

Run in a clean, disposable worktree only. Android builds use the untouched tree.
"""
import json
from pathlib import Path
import subprocess

APPROVED = "7aaba842cecab10f80e9ee72e6cae3b457fd7873"
CURRENT = "551d8d73ae1d091011d38164b103b38b87deac8e"

# git restore also removes tracked paths absent in the approved tree.
GROUPS = {
    "ios/Runner/{}": "Info.plist SonarpadRaiPlayer.swift SonarpadNativeAccessibleView.swift",
    "lib/models/{}.dart": "chromecast_media podcast",
    "lib/screens/{}.dart": """
        chromecast_screen cinema_detail_screen dailyemotion_screen favorite_radios_screen
        favorite_tvs_screen home_screen la7_episode_browser_screen la7_play_screen
        podcast_episode_player_screen radio_player_screen radio_recordings_screen
        radio_screen radio_search_results_screen recent_radios_screen sonarmusic_screen
        sonartube_screen tv_recordings_screen""",
    "lib/services/{}.dart": """
        chromecast_session dailyemotion dailyemotion_library dlna_session
        global_recording_service home_customization_service la7_episode_script
        la7_play_service radio_recording_service radio_service radio_song_recognition
        rai_native_player_service recording_feature_access sonarmusic_service
        sonartube_media_export_service sonartube_service""",
    "lib/utils/{}.dart": "home_item_catalog media_resolution_diagnostics",
    "lib/widgets/{}.dart": """
        online_ai_audiodescription_action radio_recording_schedule_action
        tv_recording_schedule_action universal_accessible_view""",
    # Use the contracts for the implementations under test.
    "test/{}_test.dart": """
        alphabetical_collections chromecast_player_return chromecast_protocol chromecast
        cinema_trailer_sonartube_contract cloud_sync_collections dailyemotion dlna_session
        favorite_channel_videos_screen global_recording_recovery la7_play_live
        la7_play_protected_browser la7_play_service media_resolution_diagnostics
        online_ai_audiodescription_extra_contract radio_recognized_song_search
        radio_schedule_recording recording_in_progress_contract sonarmusic_album_ad_actions_contract
        sonarmusic_service sonartube_audio_track_player sonartube_audio_tracks
        sonartube_playback_recovery sonartube_resolver_fallback sonartube_screen sonartube_service""",
    "integration_test/{}_test.dart": """
        cinema_trailers_live dailyemotion la7_episode_browser radio_song_recognition
        sonartube_resolver_playback""",
}

MEDIA_KEYS = """
    cinemaTrailerRegion cinemaNoPlayableFormat sonarTubeScheduledVideoUnavailable
    radioSearchSongWithSonarMusic radioRecognizeSong radioSongListening radioSongNoMatch
    radioSongFailed castAirPlay castFormatRejected castToDevice settingsShowCast
    la7ProtectedContentTitle la7RetryInSafari la7OpenProtectedEpisodePrompt
""".split()


def source(ref, path):
    return subprocess.check_output(["git", "show", f"{ref}:{path}"]).decode("utf-8")


def write(path, text):
    Path(path).write_bytes(text.encode("utf-8"))


def replace(path, old, new):
    text = Path(path).read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise ValueError(f"Review iOS 218 changes in {path}")
    write(path, text.replace(old, new))


def prepare():
    if "version: 0.5.6+" not in Path("pubspec.yaml").read_text(encoding="utf-8"):
        print("Skipping the 0.5.6 iOS overlay for another release")
        return
    paths = [fmt.format(name) for fmt, names in GROUPS.items() for name in names.split()]
    mixed = ["lib/main.dart", "ios/Runner/AppDelegate.swift", "assets/changelog.json",
             "pubspec.yaml", "pubspec.lock", "test/changelog_extra_features_contract_test.dart"]
    # Fail closed if a subsequent edit would be silently overwritten.
    subprocess.run(["git", "diff", "--quiet", CURRENT, "--", *paths, *mixed], check=True)
    subprocess.run(["git", "diff", "--cached", "--quiet"], check=True)
    subprocess.run(["git", "diff", "--quiet", "--", "lib/l10n"], check=True)
    subprocess.run(["git", "-c", "core.autocrlf=false", "restore", "--source", APPROVED,
                    "--", *paths], check=True)

    # Online imports must not inherit 0.5.6's persisted Gemini instructions or
    # Libra rendering. Keep the 181 screen, renderer and its typed preview together.
    screen = "create_ai_audiodescription_screen.dart"
    service = "ai_audiodescription_service.dart"
    preview = "audio_description_mix_preview_controller.dart"
    for folder, name in (("screens", screen), ("services", service), ("services", preview)):
        text = source(APPROVED, f"lib/{folder}/{name}")
        for dependency in (service, preview):
            text = text.replace(dependency + "'", "approved_" + dependency + "'")
        dest = Path(f"lib/{folder}/approved_{name}")
        with dest.open("xb") as file:
            file.write(text.encode("utf-8"))
    replace("lib/widgets/online_ai_audiodescription_action.dart",
            f"../screens/{screen}", f"../screens/approved_{screen}")
    replace("test/online_ai_audiodescription_extra_contract_test.dart",
            f"lib/screens/{screen}", f"lib/screens/approved_{screen}")

    # Keep the new document sharing implementation and the original media plugins.
    swift = "ios/Runner/AppDelegate.swift"
    old, new = source(APPROVED, swift), source(CURRENT, swift)
    start, end = "class SonarpadSharedMediaPlugin:", "class SonarpadPhotoLibraryImportPlugin:"
    write(swift, old[:old.index(start)] + new[new.index(start):new.index(end)] + old[old.index(end):])
    replace("lib/main.dart", "import 'screens/dailyemotion_screen.dart';\n", "")
    replace("lib/main.dart", "        '/dailyemotion': (_) => const DailyEmotionScreen(),\n", "")
    replace("pubspec.yaml", "  webview_flutter_wkwebview: 3.26.0\n", "")
    replace("pubspec.yaml", "version: 0.5.6+15", "version: 0.5.6+218")
    replace("pubspec.lock", '  webview_flutter_wkwebview:\n    dependency: "direct main"',
            '  webview_flutter_wkwebview:\n    dependency: transitive')

    for arb in Path("lib/l10n").glob("*.arb"):
        previous = json.loads(source(APPROVED, arb.as_posix()))
        strings = json.loads(arb.read_text(encoding="utf-8"))
        for key in MEDIA_KEYS:
            for field in (key, "@" + key):
                if field in previous:
                    strings[field] = previous[field]
                else:
                    strings.pop(field, None)
        write(arb, json.dumps(strings, ensure_ascii=False, indent=2) + "\n")

    log = "assets/changelog.json"
    entries = json.loads(source(CURRENT, log))
    release = next(e for e in entries if e["version"] == "0.5.6")
    del release["it_extra"]
    # The pinned 217 changelog lists radio favorite synchronization sixth in each locale.
    languages = [notes for notes in release.values() if isinstance(notes, list)]
    if len(languages) != 14 or any(len(notes) != 16 for notes in languages):
        raise ValueError("Check translations of the 0.5.6 release notes")
    for notes in languages:
        del notes[5]
    write(log, json.dumps(entries, ensure_ascii=False, indent=2) + "\n")
    replace("test/changelog_extra_features_contract_test.dart",
            """    for (final item in ['DailyEmotion', 'Shazam', 'AirPlay', 'SonarMusic']) {
      expect(current['it_extra'], contains(contains(item)));
    }""", """    expect(current.containsKey('it_extra'), isFalse);
    final translations = current.values.whereType<List>();
    expect(translations, hasLength(14));
    expect(translations, everyElement(hasLength(15)));""")


if __name__ == "__main__":
    prepare()
