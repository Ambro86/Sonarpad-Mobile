/// Compile-time switch for the signed iOS edition. Activation cannot change it.
const mediaEnabled = !bool.fromEnvironment('SONARPAD_NO_MEDIA');

/// The signed edition can restore personal files without enabling online media.
const localMediaEnabled =
    mediaEnabled || bool.fromEnvironment('SONARPAD_LOCAL_MEDIA');
