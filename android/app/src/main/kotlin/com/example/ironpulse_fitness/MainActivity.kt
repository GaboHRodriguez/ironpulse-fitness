package com.example.ironpulse_fitness

import android.content.Intent
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlin.math.PI
import kotlin.math.sin

class MainActivity : FlutterActivity() {
    private val channelName = "ironpulse/circuit_audio"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "playTone" -> {
                        val type = call.argument<String>("type") ?: "countdown"
                        playPowerUpTone(type)
                        result.success(null)
                    }
                    "setKeepScreenOn" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        runOnUiThread {
                            if (enabled) {
                                window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                            } else {
                                window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                            }
                        }
                        result.success(null)
                    }
                    "shareText" -> {
                        val text = call.argument<String>("text") ?: ""
                        val subject = call.argument<String>("subject") ?: "Rutina IronPulse Fitness"
                        runOnUiThread {
                            try {
                                val sendIntent = Intent(Intent.ACTION_SEND).apply {
                                    putExtra(Intent.EXTRA_TEXT, text)
                                    putExtra(Intent.EXTRA_SUBJECT, subject)
                                    type = "text/plain"
                                }
                                val chooser = Intent.createChooser(sendIntent, "Compartir rutina")
                                startActivity(chooser)
                            } catch (_: Exception) {}
                        }
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun playPowerUpTone(type: String) {
        Thread {
            try {
                when (type) {
                    // Pitido corto agudo para cuenta regresiva 3 - 2 - 1
                    "countdown" -> playSequence(
                        listOf(Triple(880.0, 120, 0.85))
                    )
                    // Tono enérgico agudo de inicio / cambio a TRABAJO (estilo PowerUp Timer)
                    "go" -> playSequence(
                        listOf(
                            Triple(1174.66, 110, 0.90),
                            Triple(0.0, 45, 0.0),
                            Triple(1567.98, 340, 0.95)
                        )
                    )
                    // Tono descendente distintivo de DESCANSO / TRANSICIÓN 10s
                    "rest" -> playSequence(
                        listOf(
                            Triple(659.25, 130, 0.85),
                            Triple(0.0, 45, 0.0),
                            Triple(493.88, 260, 0.85)
                        )
                    )
                    // Fanfarria triunfal de FIN DE CIRCUITO
                    "finish" -> playSequence(
                        listOf(
                            Triple(880.0, 110, 0.90),
                            Triple(0.0, 35, 0.0),
                            Triple(1108.73, 110, 0.90),
                            Triple(0.0, 35, 0.0),
                            Triple(1318.51, 130, 0.92),
                            Triple(0.0, 40, 0.0),
                            Triple(1760.0, 380, 0.95)
                        )
                    )
                    else -> playSequence(
                        listOf(Triple(880.0, 120, 0.85))
                    )
                }
            } catch (_: Exception) {
                // Ignorar errores transitorios de audio
            }
        }.start()
    }

    private fun playSequence(notes: List<Triple<Double, Int, Double>>) {
        val sampleRate = 44100
        val totalMs = notes.sumOf { it.second }
        val totalSamples = (sampleRate * totalMs) / 1000
        if (totalSamples <= 0) return

        val pcm = ShortArray(totalSamples)
        var offset = 0

        for ((freq, durationMs, volume) in notes) {
            val count = (sampleRate * durationMs) / 1000
            val fadeSamples = (sampleRate * 0.008).toInt().coerceAtMost(count / 2)

            for (i in 0 until count) {
                if (offset + i >= totalSamples) break
                if (freq <= 0.0 || volume <= 0.0) {
                    pcm[offset + i] = 0
                } else {
                    val env = when {
                        i < fadeSamples -> i.toDouble() / fadeSamples
                        i > count - fadeSamples -> (count - i).toDouble() / fadeSamples
                        else -> 1.0
                    }
                    // Onda sinusoidal con ligero 2º armónico para máxima claridad en gimnasio
                    val phase = 2.0 * PI * freq * i / sampleRate
                    val wave = 0.82 * sin(phase) + 0.18 * sin(2.0 * phase)
                    val sample = (wave * env * volume * Short.MAX_VALUE).toInt()
                        .coerceIn(Short.MIN_VALUE.toInt(), Short.MAX_VALUE.toInt())
                    pcm[offset + i] = sample.toShort()
                }
            }
            offset += count
        }

        val minBuf = AudioTrack.getMinBufferSize(
            sampleRate,
            AudioFormat.CHANNEL_OUT_MONO,
            AudioFormat.ENCODING_PCM_16BIT
        )
        val bufferBytes = maxOf(minBuf, pcm.size * 2)

        val track = AudioTrack.Builder()
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build()
            )
            .setAudioFormat(
                AudioFormat.Builder()
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .setSampleRate(sampleRate)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                    .build()
            )
            .setBufferSizeInBytes(bufferBytes)
            .setTransferMode(AudioTrack.MODE_STATIC)
            .build()

        track.write(pcm, 0, pcm.size)
        track.play()
        Thread.sleep(totalMs.toLong() + 60L)
        track.stop()
        track.release()
    }
}
