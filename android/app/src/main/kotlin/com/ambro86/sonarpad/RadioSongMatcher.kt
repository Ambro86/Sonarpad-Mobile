package com.ambro86.sonarpad

import com.shazam.shazamkit.*
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.*
import java.io.File

class RadioSongMatcher {
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)

    fun register(messenger: BinaryMessenger) {
        MethodChannel(messenger, "sonarpad/radio_song").setMethodCallHandler { call, result ->
            if (call.method != "match") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val path = call.argument<String>("path")
            val token = call.argument<String>("token")
            if (path == null || token.isNullOrBlank()) {
                result.error("configuration", null, null)
                return@setMethodCallHandler
            }
            scope.launch {
                try {
                    val label = withTimeout(20_000) {
                        withContext(Dispatchers.IO) { identify(File(path), token) }
                    }
                    result.success(label)
                } catch (e: ShazamKitMatchException) {
                    result.error("shazam_" + e.matchError.name.lowercase(), null, null)
                } catch (_: Exception) {
                    result.error("catalog_error", null, null)
                }
            }
        }
    }

    private suspend fun identify(file: File, token: String): String? {
        require(file.length() in 2L..384000L)
        val pcm = file.readBytes()
        val signature = when (val generator = ShazamKit.createSignatureGenerator(AudioSampleRateInHz.SAMPLE_RATE_16000)) {
            is ShazamKitResult.Success -> generator.data.run {
                append(pcm, pcm.size, 0)
                generateSignature()
            }
            is ShazamKitResult.Failure -> throw IllegalStateException("signature")
        }
        val catalog = ShazamKit.createShazamCatalog(DeveloperTokenProvider { DeveloperToken(token) })
        val session = when (val created = ShazamKit.createSession(catalog)) {
            is ShazamKitResult.Success -> created.data
            is ShazamKitResult.Failure -> throw IllegalStateException("session")
        }
        var match = session.match(signature)
        if (match is MatchResult.Error && match.exception.matchError == MatchError.MATCH_ATTEMPT_FAILED) {
            delay(1000)
            match = session.match(signature)
        }
        return when (match) {
            is MatchResult.Match -> match.matchedMediaItems.firstOrNull()?.let { item ->
                listOfNotNull(item.title, item.artist).filter { it.isNotBlank() }.joinToString(" — ").ifBlank { null }
            }
            is MatchResult.NoMatch -> null
            is MatchResult.Error -> throw match.exception
        }
    }

    fun dispose() { scope.cancel() }
}
