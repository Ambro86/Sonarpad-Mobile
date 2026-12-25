/// Compile-time switch for the signed iOS edition. Activation cannot change it.
const mediaEnabled = !bool.fromEnvironment('SONARPAD_NO_MEDIA');

/// The signed edition can restore personal files without enabling online media.
const localMediaEnabled =
    mediaEnabled || bool.fromEnvironment('SONARPAD_LOCAL_MEDIA');

/// Signed iOS adds podcast listening and personal creation tools separately
/// from the full edition's streaming, recording and download integrations.
const podcastsAndCreationEnabled = mediaEnabled ||
    (localMediaEnabled && bool.fromEnvironment('SONARPAD_PODCASTS_AND_CREATION'));

/// Enable radio discovery and listening independently of stream recording.
const radioEnabled = mediaEnabled ||
    (podcastsAndCreationEnabled && bool.fromEnvironment('SONARPAD_RADIO'));

const audioCatalogsEnabled = mediaEnabled ||
    (radioEnabled && bool.fromEnvironment('SONARPAD_AUDIO_CATALOGS'));

/// Italian services retain their existing code checks, without media export.
const italianStreamingEnabled = mediaEnabled ||
    (audioCatalogsEnabled && bool.fromEnvironment('SONARPAD_ITALIAN_STREAMING'));

const sonarStreamingEnabled = mediaEnabled ||
    (italianStreamingEnabled && bool.fromEnvironment('SONARPAD_SONAR_STREAMING'));

/// Dailymotion, cinema trailers and TGCOM24 video in the signed iOS edition.
const videoStreamingEnabled = mediaEnabled ||
    (sonarStreamingEnabled && bool.fromEnvironment('SONARPAD_VIDEO_STREAMING'));
