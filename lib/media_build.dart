/// Compile-time switch for the signed iOS edition. Activation cannot change it.
const mediaEnabled = !bool.fromEnvironment('SONARPAD_NO_MEDIA');
