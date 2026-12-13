#!/usr/bin/env bash
set -e

mkdir -p app/src/main/java/com/example/lancast
mkdir -p app/src/main/res/drawable
mkdir -p app/src/main/res/mipmap-anydpi-v26
mkdir -p app/src/main/res/values

mkdir -p tv/src/main/java/com/example/lancasttv
mkdir -p tv/src/main/res/drawable
mkdir -p tv/src/main/res/mipmap-anydpi-v26
mkdir -p tv/src/main/res/values
mkdir -p tv/src/main/res/xml

mkdir -p gradle/wrapper

# ==================== GRADLE BASE CONFIG ====================
cat << 'EOF' > gradle.properties
android.useAndroidX=true
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
EOF

cat << 'EOF' > settings.gradle.kts
pluginManagement {
    repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "VDOCastSuite"
include(":app", ":tv")
EOF

cat << 'EOF' > build.gradle.kts
plugins {
    id("com.android.application") version "8.5.2" apply false
    id("org.jetbrains.kotlin.android") version "1.9.24" apply false
}
EOF

# ==================== 1. PHONE SENDER & REMOTE MODULE (:app) ====================
cat << 'EOF' > app/build.gradle.kts
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.example.lancast"
    compileSdk = 34
    defaultConfig {
        applicationId = "com.example.lancast"
        minSdk = 24
        targetSdk = 34
        versionCode = 2
        versionName = "2.0"
    }
    signingConfigs {
        create("release") {
            storeFile = rootProject.file("release.keystore")
            storePassword = "vdocast"
            keyAlias = "vdocast"
            keyPassword = "vdocast"
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = signingConfigs.getByName("release")
        }
    }
    buildFeatures { compose = true }
    composeOptions { kotlinCompilerExtensionVersion = "1.5.14" }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
}

dependencies {
    implementation("org.nanohttpd:nanohttpd:2.3.1")
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.activity:activity-compose:1.9.2")
    implementation(platform("androidx.compose:compose-bom:2024.09.00"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.ui:ui-graphics")
    implementation("androidx.compose.ui:ui-tooling-preview")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-extended")
    implementation("androidx.media:media:1.7.0")
}
EOF

# App Strings
cat << 'EOF' > app/src/main/res/values/strings.xml
<resources>
    <string name="app_name">VDO Remote</string>
</resources>
EOF

# Modern Professional App Vector Icons (VDO Remote)
cat << 'EOF' > app/src/main/res/drawable/ic_launcher_background.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#0F131C"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#181D2A"
        android:pathData="M54,54m-46,0a46,46 0,1 1,92 0a46,46 0,1 1,-92 0" />
</vector>
EOF

cat << 'EOF' > app/src/main/res/drawable/ic_launcher_foreground.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <!-- Radiating Cast Signal Waves -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M34,33 A20,20 0 0,0 34,51" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M26,27 A28,28 0 0,0 26,57" />

    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M74,33 A20,20 0 0,1 74,51" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M82,27 A28,28 0 0,1 82,57" />

    <!-- Modern Remote Chassis -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M48,25 h12 c5.5,0 10,4.5 10,10 v38 c0,5.5 -4.5,10 -10,10 h-12 c-5.5,0 -10,-4.5 -10,-10 v-38 c0,-5.5 4.5,-10 10,-10 z" />

    <!-- Inset Screen Display -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M48,29 h12 c3.3,0 6,2.7 6,6 v12 c0,3.3 -2.7,6 -6,6 h-12 c-3.3,0 -6,-2.7 -6,-6 v-12 c0,-3.3 2.7,-6 6,-6 z" />

    <!-- Radiant Play Beacon Inside Screen -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M50.5,35.8 c-0.7,-0.4 -1.5,0 -1.5,0.8 v8.8 c0,0.8 0.8,1.2 1.5,0.8 l7.5,-4.4 c0.7,-0.4 0.7,-1.2 0,-1.6 z" />

    <!-- Modern Tactile Navigation D-Pad Wheel -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M54,67 m-8,0 a8,8 0,1,0 16,0 a8,8 0,1,0 -16,0" />

    <!-- Center OK Action Dot -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M54,67 m-2.8,0 a2.8,2.8 0,1,0 5.6,0 a2.8,2.8 0,1,0 -5.6,0" />

    <!-- D-Pad Directional Ticks -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="1.2"
        android:strokeLineCap="round"
        android:pathData="M54,60.5 v1.5 M54,72 v1.5 M47.5,67 h1.5 M59,67 h1.5" />
</vector>
EOF

cat << 'EOF' > app/src/main/res/drawable/ic_launcher.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#0F131C"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#181D2A"
        android:pathData="M54,54m-46,0a46,46 0,1 1,92 0a46,46 0,1 1,-92 0" />

    <!-- Radiating Cast Signal Waves -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M34,33 A20,20 0 0,0 34,51" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M26,27 A28,28 0 0,0 26,57" />

    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M74,33 A20,20 0 0,1 74,51" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M82,27 A28,28 0 0,1 82,57" />

    <!-- Modern Remote Chassis -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M48,25 h12 c5.5,0 10,4.5 10,10 v38 c0,5.5 -4.5,10 -10,10 h-12 c-5.5,0 -10,-4.5 -10,-10 v-38 c0,-5.5 4.5,-10 10,-10 z" />

    <!-- Inset Screen Display -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M48,29 h12 c3.3,0 6,2.7 6,6 v12 c0,3.3 -2.7,6 -6,6 h-12 c-3.3,0 -6,-2.7 -6,-6 v-12 c0,-3.3 2.7,-6 6,-6 z" />

    <!-- Radiant Play Beacon Inside Screen -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M50.5,35.8 c-0.7,-0.4 -1.5,0 -1.5,0.8 v8.8 c0,0.8 0.8,1.2 1.5,0.8 l7.5,-4.4 c0.7,-0.4 0.7,-1.2 0,-1.6 z" />

    <!-- Modern Tactile Navigation D-Pad Wheel -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M54,67 m-8,0 a8,8 0,1,0 16,0 a8,8 0,1,0 -16,0" />

    <!-- Center OK Action Dot -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M54,67 m-2.8,0 a2.8,2.8 0,1,0 5.6,0 a2.8,2.8 0,1,0 -5.6,0" />

    <!-- D-Pad Directional Ticks -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="1.2"
        android:strokeLineCap="round"
        android:pathData="M54,60.5 v1.5 M54,72 v1.5 M47.5,67 h1.5 M59,67 h1.5" />
</vector>
EOF

cat << 'EOF' > app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
EOF

cat << 'EOF' > app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
EOF

cat << 'EOF' > app/src/main/AndroidManifest.xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
    <uses-permission android:name="android.permission.CHANGE_WIFI_MULTICAST_STATE" />
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    <uses-permission android:name="android.permission.VIBRATE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK" />
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />

    <application
        android:label="@string/app_name"
        android:icon="@mipmap/ic_launcher"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:usesCleartextTraffic="true"
        android:theme="@android:style/Theme.Material.NoActionBar">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:configChanges="orientation|screenSize|screenLayout">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.SEND" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:mimeType="video/*" />
            </intent-filter>
        </activity>
        <service
            android:name=".CastServerService"
            android:exported="false"
            android:foregroundServiceType="mediaPlayback" />
    </application>
</manifest>
EOF

cat << 'EOF' > app/src/main/java/com/example/lancast/CastServerService.kt
package com.example.lancast

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.net.wifi.WifiManager
import android.os.Build
import android.os.IBinder
import android.os.ParcelFileDescriptor
import android.os.PowerManager
import android.provider.OpenableColumns
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.app.NotificationCompat
import fi.iki.elonen.NanoHTTPD
import org.json.JSONObject
import java.util.concurrent.atomic.AtomicInteger

data class TvPlaybackState(
    val status: String = "idle",
    val currentTime: Double = 0.0,
    val duration: Double = 0.0,
    val volume: Float = 1.0f,
    val muted: Boolean = false,
    val playbackRate: Float = 1.0f,
    val aspectRatio: String = "contain",
    val title: String = ""
)

class CastServerService : Service() {

    companion object {
        var currentVideoUri: Uri? = null
        var currentVideoTitle: String = ""
        var lastCommand: String = ""
        var lastValue: Double = 0.0
        var lastStrVal: String = ""
        val seq = AtomicInteger(0)

        // Reactive Compose State for real-time TV telemetry
        var tvStatus by mutableStateOf(TvPlaybackState())

        fun pushCommand(cmd: String, value: Double = 0.0, strVal: String = "") {
            lastCommand = cmd
            lastValue = value
            lastStrVal = strVal
            seq.incrementAndGet()
        }
    }

    private var server: VideoHttpServer? = null
    private var nsdManager: NsdManager? = null
    private var registrationListener: NsdManager.RegistrationListener? = null
    private var multicastLock: WifiManager.MulticastLock? = null
    private var wakeLock: PowerManager.WakeLock? = null

    override fun onCreate() {
        super.onCreate()
        acquireLocks()
        updateForegroundNotification("VDO Remote Active", false)
        server = VideoHttpServer(5050).apply { start(NanoHTTPD.SOCKET_READ_TIMEOUT, false) }
        registerNsdService(5050)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        intent?.data?.let { uri ->
            currentVideoUri = uri
        }
        when (intent?.action) {
            "ACTION_TOGGLE" -> pushCommand("toggle")
            "ACTION_REWIND" -> pushCommand("seekRelative", -15.0)
            "ACTION_FF" -> pushCommand("seekRelative", 15.0)
            "ACTION_STOP" -> pushCommand("stop")
        }
        return START_STICKY
    }

    override fun onDestroy() {
        try { registrationListener?.let { nsdManager?.unregisterService(it) } } catch (_: Exception) {}
        server?.stop()
        releaseLocks()
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun acquireLocks() {
        try {
            val wifiManager = applicationContext.getSystemService(Context.WIFI_SERVICE) as? WifiManager
            multicastLock = wifiManager?.createMulticastLock("vdocast_multicast_lock")?.apply {
                setReferenceCounted(true)
                acquire()
            }
            val powerManager = getSystemService(Context.POWER_SERVICE) as? PowerManager
            wakeLock = powerManager?.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "vdocast:wakelock")?.apply {
                acquire(24 * 60 * 60 * 1000L)
            }
        } catch (_: Exception) {}
    }

    private fun releaseLocks() {
        try { if (multicastLock?.isHeld == true) multicastLock?.release() } catch (_: Exception) {}
        try { if (wakeLock?.isHeld == true) wakeLock?.release() } catch (_: Exception) {}
    }

    private fun registerNsdService(port: Int) {
        val serviceInfo = NsdServiceInfo().apply {
            serviceName = "VDOCastPhone"
            serviceType = "_vdocast._tcp."
            setPort(port)
        }
        nsdManager = getSystemService(Context.NSD_SERVICE) as NsdManager
        registrationListener = object : NsdManager.RegistrationListener {
            override fun onServiceRegistered(info: NsdServiceInfo) {}
            override fun onRegistrationFailed(info: NsdServiceInfo, errorCode: Int) {}
            override fun onServiceUnregistered(info: NsdServiceInfo) {}
            override fun onUnregistrationFailed(info: NsdServiceInfo, errorCode: Int) {}
        }
        nsdManager?.registerService(serviceInfo, NsdManager.PROTOCOL_DNS_SD, registrationListener)
    }

    fun updateForegroundNotification(title: String, isPlaying: Boolean) {
        val channelId = "vdocast_server"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(channelId, "VDO Remote Streaming", NotificationManager.IMPORTANCE_LOW)
            getSystemService(NotificationManager::class.java)?.createNotificationChannel(channel)
        }

        val flag = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE else PendingIntent.FLAG_UPDATE_CURRENT

        val toggleIntent = Intent(this, CastServerService::class.java).apply { action = "ACTION_TOGGLE" }
        val togglePending = PendingIntent.getService(this, 1, toggleIntent, flag)

        val rewIntent = Intent(this, CastServerService::class.java).apply { action = "ACTION_REWIND" }
        val rewPending = PendingIntent.getService(this, 2, rewIntent, flag)

        val ffIntent = Intent(this, CastServerService::class.java).apply { action = "ACTION_FF" }
        val ffPending = PendingIntent.getService(this, 3, ffIntent, flag)

        val stopIntent = Intent(this, CastServerService::class.java).apply { action = "ACTION_STOP" }
        val stopPending = PendingIntent.getService(this, 4, stopIntent, flag)

        val notification = NotificationCompat.Builder(this, channelId)
            .setContentTitle(if (title.isNotEmpty()) title else "VDO Remote Active")
            .setContentText("Broadcasting to VDO TV on Wi-Fi (Port 5050)")
            .setSmallIcon(android.R.drawable.ic_media_play)
            .addAction(android.R.drawable.ic_media_rew, "-15s", rewPending)
            .addAction(if (isPlaying) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play, if (isPlaying) "Pause" else "Play", togglePending)
            .addAction(android.R.drawable.ic_media_ff, "+15s", ffPending)
            .addAction(android.R.drawable.ic_menu_close_clear_cancel, "Stop", stopPending)
            .setOngoing(isPlaying)
            .build()

        startForeground(101, notification)
    }

    inner class VideoHttpServer(port: Int) : NanoHTTPD(port) {
        override fun serve(session: IHTTPSession): Response {
            return when (session.uri) {
                "/", "/tv" -> newFixedLengthResponse(Response.Status.OK, "text/html", TV_HTML)
                "/api/state" -> {
                    val json = JSONObject().apply {
                        put("seq", seq.get())
                        put("cmd", lastCommand)
                        put("val", lastValue)
                        put("strVal", lastStrVal)
                    }
                    newFixedLengthResponse(Response.Status.OK, "application/json", json.toString())
                }
                "/api/status" -> {
                    if (session.method == Method.POST) {
                        val files = HashMap<String, String>()
                        try {
                            session.parseBody(files)
                            val postData = files["postData"]
                            if (!postData.isNullOrBlank()) parseAndApplyStatus(postData)
                        } catch (_: Exception) {}
                    } else {
                        val s = session.parms["s"]
                        if (!s.isNullOrBlank()) parseAndApplyStatus(s)
                    }
                    newFixedLengthResponse(Response.Status.OK, "application/json", "{\"ok\":true}")
                }
                "/stream" -> streamCurrentVideo(session)
                else -> newFixedLengthResponse(Response.Status.NOT_FOUND, "text/plain", "Not Found")
            }
        }

        private fun parseAndApplyStatus(rawJson: String) {
            try {
                val json = JSONObject(rawJson)
                val state = TvPlaybackState(
                    status = json.optString("status", "idle"),
                    currentTime = json.optDouble("currentTime", 0.0),
                    duration = json.optDouble("duration", 0.0),
                    volume = json.optDouble("volume", 1.0).toFloat(),
                    muted = json.optBoolean("muted", false),
                    playbackRate = json.optDouble("playbackRate", 1.0).toFloat(),
                    aspectRatio = json.optString("aspectRatio", "contain"),
                    title = json.optString("title", "")
                )
                tvStatus = state
                updateForegroundNotification(
                    if (state.title.isNotEmpty()) state.title else currentVideoTitle,
                    state.status == "playing"
                )
            } catch (_: Exception) {}
        }

        private fun streamCurrentVideo(session: IHTTPSession): Response {
            val uri = currentVideoUri ?: return newFixedLengthResponse(Response.Status.NOT_FOUND, "text/plain", "No video selected")

            var mime = contentResolver.getType(uri)
            if (mime.isNullOrBlank() || mime == "video/*" || mime == "application/octet-stream") {
                val ext = uri.path?.substringAfterLast('.', "")?.lowercase()
                mime = when (ext) {
                    "mp4", "m4v" -> "video/mp4"
                    "mkv" -> "video/x-matroska"
                    "webm" -> "video/webm"
                    "mov" -> "video/quicktime"
                    "avi" -> "video/x-msvideo"
                    "ts" -> "video/mp2t"
                    else -> "video/mp4"
                }
            }

            val pfd = try {
                contentResolver.openFileDescriptor(uri, "r")
            } catch (e: Exception) {
                null
            } ?: return newFixedLengthResponse(Response.Status.INTERNAL_ERROR, "text/plain", "Cannot open video file")

            var fileSize = pfd.statSize
            if (fileSize <= 0) {
                try {
                    contentResolver.query(uri, arrayOf(OpenableColumns.SIZE), null, null, null)?.use { cursor ->
                        if (cursor.moveToFirst()) {
                            val sizeIdx = cursor.getColumnIndex(OpenableColumns.SIZE)
                            if (sizeIdx != -1) fileSize = cursor.getLong(sizeIdx)
                        }
                    }
                } catch (_: Exception) {}
            }

            val rangeHeader = session.headers["range"]

            return if (rangeHeader != null && rangeHeader.startsWith("bytes=")) {
                val parts = rangeHeader.removePrefix("bytes=").split("-")
                val start = parts[0].toLongOrNull() ?: 0L
                val end = if (parts.size > 1 && parts[1].isNotEmpty()) parts[1].toLong() else (if (fileSize > 0) fileSize - 1 else start + 1024 * 1024)
                val length = (end - start) + 1
                val fis = ParcelFileDescriptor.AutoCloseInputStream(pfd)
                try {
                    fis.channel.position(start)
                } catch (_: Exception) {
                    try { fis.skip(start) } catch (_: Exception) {}
                }
                newFixedLengthResponse(Response.Status.PARTIAL_CONTENT, mime, fis, length).apply {
                    addHeader("Accept-Ranges", "bytes")
                    addHeader("Content-Range", "bytes $start-$end/${if (fileSize > 0) fileSize.toString() else "*"}")
                }
            } else {
                val fis = ParcelFileDescriptor.AutoCloseInputStream(pfd)
                newFixedLengthResponse(Response.Status.OK, mime, fis, if (fileSize > 0) fileSize else -1).apply {
                    addHeader("Accept-Ranges", "bytes")
                }
            }
        }
    }

    private val TV_HTML = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>VDO TV</title>
        <style>
          * { margin: 0; padding: 0; box-sizing: border-box; -webkit-user-select: none; user-select: none; }
          body { background: #000; color: #fff; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; width: 100vw; height: 100vh; overflow: hidden; display: flex; align-items: center; justify-content: center; }

          /* Ambient Standby Mode */
          #ambient {
            position: absolute; inset: 0; display: flex; flex-direction: column; align-items: center; justify-content: center;
            background: radial-gradient(circle at 50% 38%, #111e38 0%, #060a14 60%, #020409 100%);
            z-index: 10; transition: opacity 0.4s ease;
          }
          .brand-logo { display: flex; align-items: center; gap: 16px; margin-bottom: 24px; }
          .logo-icon { width: 62px; height: 62px; border-radius: 18px; background: linear-gradient(135deg, #00e5ff, #3b82f6); display: flex; align-items: center; justify-content: center; box-shadow: 0 0 35px rgba(0, 229, 255, 0.45); }
          .logo-icon svg { width: 36px; height: 36px; fill: #fff; }
          .brand-title { font-size: 46px; font-weight: 900; letter-spacing: -1.5px; background: linear-gradient(90deg, #00e5ff, #60a5fa, #c084fc); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
          .clock { font-size: 80px; font-weight: 200; letter-spacing: 2px; color: #f8fafc; text-shadow: 0 2px 14px rgba(0,0,0,0.6); margin-bottom: 6px; }
          .date { font-size: 20px; color: #94a3b8; margin-bottom: 36px; text-transform: uppercase; letter-spacing: 1.5px; }

          .status-card {
            background: rgba(15, 23, 42, 0.78); backdrop-filter: blur(16px); border: 1px solid rgba(255, 255, 255, 0.12);
            padding: 18px 32px; border-radius: 22px; display: flex; align-items: center; gap: 16px; box-shadow: 0 10px 36px rgba(0,0,0,0.55);
          }
          .pulse-dot { width: 12px; height: 12px; border-radius: 50%; background: #22c55e; box-shadow: 0 0 14px #22c55e; animation: pulse 2s infinite; }
          @keyframes pulse { 0% { opacity: 0.4; transform: scale(0.9); } 50% { opacity: 1; transform: scale(1.1); } 100% { opacity: 0.4; transform: scale(0.9); } }
          .status-text { font-size: 18px; font-weight: 600; color: #f1f5f9; }
          .status-sub { font-size: 14px; color: #94a3b8; }
          .ip-badge { background: rgba(0, 229, 255, 0.2); color: #00e5ff; padding: 4px 10px; border-radius: 8px; font-weight: 700; font-family: monospace; }

          /* Video Player */
          video {
            position: absolute; inset: 0; width: 100vw; height: 100vh; object-fit: contain; background: #000; display: none; z-index: 5;
          }

          /* Cinematic On-Screen Display (OSD) */
          #osd {
            position: absolute; inset: 0; z-index: 20; pointer-events: none; display: flex; flex-direction: column; justify-content: space-between;
            padding: 40px 60px; background: linear-gradient(180deg, rgba(0,0,0,0.8) 0%, transparent 22%, transparent 75%, rgba(0,0,0,0.92) 100%);
            opacity: 0; transition: opacity 0.35s ease;
          }
          #osd.visible { opacity: 1; }

          .osd-top { display: flex; align-items: center; justify-content: space-between; }
          .video-title { font-size: 28px; font-weight: 700; color: #fff; text-shadow: 0 2px 8px rgba(0,0,0,0.8); max-width: 70vw; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
          .osd-badges { display: flex; gap: 12px; }
          .badge { background: rgba(255, 255, 255, 0.16); backdrop-filter: blur(8px); padding: 6px 14px; border-radius: 8px; font-size: 14px; font-weight: 600; text-transform: uppercase; }

          .osd-bottom { display: flex; flex-direction: column; gap: 12px; }
          .progress-bar-container { position: relative; width: 100%; height: 8px; background: rgba(255, 255, 255, 0.22); border-radius: 4px; overflow: hidden; }
          .buffer-bar { position: absolute; top: 0; left: 0; height: 100%; background: rgba(255, 255, 255, 0.35); width: 0%; border-radius: 4px; }
          .progress-bar { position: absolute; top: 0; left: 0; height: 100%; background: linear-gradient(90deg, #00e5ff, #38bdf8); width: 0%; border-radius: 4px; box-shadow: 0 0 10px #00e5ff; }
          .time-row { display: flex; justify-content: space-between; font-size: 18px; font-weight: 500; color: #cbd5e1; text-shadow: 0 1px 4px rgba(0,0,0,0.8); }

          /* HUD Center Alert Toast */
          #hud {
            position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%) scale(0.9);
            background: rgba(11, 15, 25, 0.92); backdrop-filter: blur(18px); border: 1px solid rgba(255, 255, 255, 0.16);
            padding: 18px 36px; border-radius: 24px; display: flex; align-items: center; gap: 16px;
            z-index: 30; opacity: 0; pointer-events: none; transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 12px 42px rgba(0,0,0,0.65);
          }
          #hud.show { opacity: 1; transform: translate(-50%, -50%) scale(1); }
          .hud-icon { font-size: 32px; }
          .hud-text { font-size: 24px; font-weight: 700; color: #f8fafc; }
        </style>
        </head>
        <body>

          <!-- Ambient Mode Screen -->
          <div id="ambient">
            <div class="brand-logo">
              <div class="logo-icon">
                <svg viewBox="0 0 24 24"><path d="M21 3H3c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h5v2h8v-2h5c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 14H3V5h18v12z"/></svg>
              </div>
              <div class="brand-title">VDO TV</div>
            </div>
            <div class="clock" id="clock">--:--</div>
            <div class="date" id="date">Ready to Cast</div>
            <div class="status-card">
              <div class="pulse-dot"></div>
              <div>
                <div class="status-text">Connected to Wi-Fi</div>
                <div class="status-sub">Select or share video from <span class="ip-badge">VDO Remote</span></div>
              </div>
            </div>
          </div>

          <!-- Video Element -->
          <video id="v" playsinline preload="auto"></video>

          <!-- OSD Overlay -->
          <div id="osd">
            <div class="osd-top">
              <div class="video-title" id="osd-title">Playing Video</div>
              <div class="osd-badges">
                <div class="badge" id="badge-speed">1.0x</div>
                <div class="badge" id="badge-aspect">Fit</div>
              </div>
            </div>
            <div class="osd-bottom">
              <div class="progress-bar-container">
                <div class="buffer-bar" id="buffer-bar"></div>
                <div class="progress-bar" id="progress-bar"></div>
              </div>
              <div class="time-row">
                <span id="time-current">00:00</span>
                <span id="time-total">00:00</span>
              </div>
            </div>
          </div>

          <!-- Center HUD Alert -->
          <div id="hud">
            <div class="hud-icon" id="hud-icon">▶</div>
            <div class="hud-text" id="hud-text">Playing</div>
          </div>

        <script>
          const v = document.getElementById('v');
          const ambient = document.getElementById('ambient');
          const osd = document.getElementById('osd');
          const hud = document.getElementById('hud');
          const hudIcon = document.getElementById('hud-icon');
          const hudText = document.getElementById('hud-text');
          const clockEl = document.getElementById('clock');
          const dateEl = document.getElementById('date');
          const progressBar = document.getElementById('progress-bar');
          const bufferBar = document.getElementById('buffer-bar');
          const timeCurrent = document.getElementById('time-current');
          const timeTotal = document.getElementById('time-total');
          const osdTitle = document.getElementById('osd-title');
          const badgeSpeed = document.getElementById('badge-speed');
          const badgeAspect = document.getElementById('badge-aspect');

          let currentTitle = 'Video';
          let lastSeq = 0;
          let osdTimer = null;
          let hudTimer = null;
          let isMutedByCommand = false;

          function ensureAudioEnabled() {
            if (v.muted && !isMutedByCommand) {
              v.muted = false;
            }
            if (v.volume === 0 && !isMutedByCommand) {
              v.volume = 1.0;
            }
          }
          window.addEventListener('click', ensureAudioEnabled);
          window.addEventListener('keydown', ensureAudioEnabled);

          function updateClock() {
            const now = new Date();
            clockEl.innerText = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
            dateEl.innerText = now.toLocaleDateString([], { weekday: 'long', month: 'short', day: 'numeric' });
          }
          setInterval(updateClock, 1000);
          updateClock();

          function formatTime(s) {
            if (isNaN(s) || s < 0) s = 0;
            const m = Math.floor(s / 60);
            const sec = Math.floor(s % 60);
            return (m < 10 ? '0' : '') + m + ':' + (sec < 10 ? '0' : '') + sec;
          }

          function showOsd() {
            osd.classList.add('visible');
            clearTimeout(osdTimer);
            osdTimer = setTimeout(() => { osd.classList.remove('visible'); }, 3000);
          }

          function showHud(icon, text) {
            hudIcon.innerText = icon;
            hudText.innerText = text;
            hud.classList.add('show');
            clearTimeout(hudTimer);
            hudTimer = setTimeout(() => { hud.classList.remove('show'); }, 1500);
            showOsd();
          }

          async function reportStatus() {
            try {
              const isBuffering = v.seeking || (v.readyState > 0 && v.readyState < 3);
              const statusObj = {
                status: v.style.display === 'none' ? 'idle' : (v.ended ? 'ended' : (isBuffering ? 'buffering' : (v.paused ? 'paused' : 'playing'))),
                currentTime: v.currentTime || 0,
                duration: isNaN(v.duration) ? 0 : v.duration,
                volume: v.volume,
                muted: v.muted,
                playbackRate: v.playbackRate,
                aspectRatio: v.style.objectFit || 'contain',
                title: currentTitle
              };
              await fetch('/api/status', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(statusObj)
              });
            } catch(e) {}
          }

          v.addEventListener('error', function() {
            const code = v.error ? v.error.code : 0;
            showHud('⚠️', 'Playback error (Code ' + code + ')');
            reportStatus();
          });

          v.addEventListener('timeupdate', () => {
            if (v.duration) {
              const pct = (v.currentTime / v.duration) * 100;
              progressBar.style.width = pct + '%';
              timeCurrent.innerText = formatTime(v.currentTime);
              timeTotal.innerText = formatTime(v.duration);
            }
            if (v.buffered && v.buffered.length > 0 && v.duration) {
              const bufEnd = v.buffered.end(v.buffered.length - 1);
              bufferBar.style.width = ((bufEnd / v.duration) * 100) + '%';
            }
          });

          v.addEventListener('volumechange', () => {
            if (v.muted && !isMutedByCommand) {
              v.muted = false;
            }
            reportStatus();
          });

          v.addEventListener('play', () => {
            ensureAudioEnabled();
            reportStatus();
          });
          v.addEventListener('pause', () => { reportStatus(); });
          v.addEventListener('ended', () => {
            reportStatus();
            showHud('⏹', 'Playback Ended');
          });

          setInterval(async () => {
            try {
              const r = await fetch('/api/state');
              const s = await r.json();
              if (s.seq === lastSeq) return;
              lastSeq = s.seq;

              if (s.cmd === 'load') {
                currentTitle = s.strVal || 'Now Playing';
                osdTitle.innerText = currentTitle;
                ambient.style.display = 'none';
                v.style.display = 'block';

                v.pause();
                v.src = '/stream?t=' + s.seq;
                v.load();
                
                isMutedByCommand = false;
                v.muted = false;
                v.volume = 1.0;
                
                const playPromise = v.play();
                if (playPromise !== undefined) {
                  playPromise.then(() => {
                    v.muted = false;
                  }).catch((err) => {
                    v.muted = true;
                    v.play().then(() => {
                      setTimeout(() => { v.muted = false; }, 200);
                    }).catch(()=>{});
                  });
                }
                showHud('▶', 'Playing');
              } else if (s.cmd === 'play') {
                ensureAudioEnabled();
                v.play().catch(() => {
                  v.muted = true;
                  v.play().then(() => { v.muted = false; }).catch(()=>{});
                });
                showHud('▶', 'Play');
              } else if (s.cmd === 'pause') {
                v.pause();
                showHud('⏸', 'Paused');
              } else if (s.cmd === 'toggle') {
                ensureAudioEnabled();
                if (v.paused) {
                  v.play().catch(() => {
                    v.muted = true;
                    v.play().then(() => { v.muted = false; }).catch(()=>{});
                  });
                  showHud('▶', 'Play');
                } else {
                  v.pause();
                  showHud('⏸', 'Paused');
                }
              } else if (s.cmd === 'seekRelative') {
                ensureAudioEnabled();
                v.currentTime = Math.max(0, Math.min(v.duration || 999999, v.currentTime + (s.val || 0)));
                const sign = s.val >= 0 ? '+' : '';
                showHud(s.val >= 0 ? '⏩' : '⏪', sign + s.val + 's (' + formatTime(v.currentTime) + ')');
              } else if (s.cmd === 'seekAbsolute') {
                ensureAudioEnabled();
                v.currentTime = Math.max(0, Math.min(v.duration || 999999, s.val || 0));
                showHud('⏩', formatTime(v.currentTime));
              } else if (s.cmd === 'setVolume') {
                v.volume = Math.max(0, Math.min(1, s.val));
                if (v.volume > 0) {
                  isMutedByCommand = false;
                  v.muted = false;
                }
                showHud('🔊', Math.round(v.volume * 100) + '%');
              } else if (s.cmd === 'volumeRelative') {
                v.volume = Math.max(0, Math.min(1, v.volume + (s.val || 0)));
                if (v.volume > 0) {
                  isMutedByCommand = false;
                  v.muted = false;
                }
                showHud('🔊', Math.round(v.volume * 100) + '%');
              } else if (s.cmd === 'mute') {
                isMutedByCommand = !isMutedByCommand;
                v.muted = isMutedByCommand;
                showHud(v.muted ? '🔇' : '🔊', v.muted ? 'Muted' : Math.round(v.volume * 100) + '%');
              } else if (s.cmd === 'setSpeed') {
                v.playbackRate = s.val || 1.0;
                badgeSpeed.innerText = v.playbackRate + 'x';
                showHud('⚡', v.playbackRate + 'x Speed');
              } else if (s.cmd === 'setAspect') {
                v.style.objectFit = s.strVal || 'contain';
                badgeAspect.innerText = s.strVal === 'cover' ? 'Fill' : (s.strVal === 'fill' ? 'Stretch' : 'Fit');
                showHud('🔲', 'Aspect: ' + badgeAspect.innerText);
              } else if (s.cmd === 'stop') {
                v.pause();
                v.src = '';
                v.style.display = 'none';
                ambient.style.display = 'flex';
                showHud('⏹', 'Standby');
              } else if (s.cmd === 'menu') {
                osd.classList.contains('visible') ? osd.classList.remove('visible') : showOsd();
              } else if (s.cmd === 'type') {
                showHud('⌨️', s.strVal || 'Typed');
              } else if (s.cmd === 'typeAndEnter') {
                showHud('🔍', s.strVal || 'Search');
                if (s.strVal && (s.strVal.startsWith('http://') || s.strVal.startsWith('https://'))) {
                  v.pause();
                  v.src = s.strVal;
                  v.load();
                  v.play().catch(()=>{});
                  ambient.style.display = 'none';
                  v.style.display = 'block';
                }
              } else if (s.cmd === 'key') {
                showHud('⌨️', (s.strVal || 'KEY').toUpperCase());
              }
              reportStatus();
            } catch(e) {}
          }, 200);

          setInterval(reportStatus, 500);

          window.handleTvKey = function(action, val) {
            ensureAudioEnabled();
            if (action === 'toggle') {
              if (v.paused) {
                v.play().catch(() => {
                  v.muted = true;
                  v.play().then(() => { v.muted = false; }).catch(()=>{});
                });
                showHud('▶', 'Play');
              } else {
                v.pause();
                showHud('⏸', 'Paused');
              }
            } else if (action === 'play') {
              v.play().catch(() => {
                v.muted = true;
                v.play().then(() => { v.muted = false; }).catch(()=>{});
              });
              showHud('▶', 'Play');
            } else if (action === 'pause') {
              v.pause();
              showHud('⏸', 'Paused');
            } else if (action === 'seek') {
              v.currentTime = Math.max(0, Math.min(v.duration || 999999, v.currentTime + (val || 0)));
              showHud(val >= 0 ? '⏩' : '⏪', (val >= 0 ? '+' : '') + val + 's');
            } else if (action === 'volume') {
              v.volume = Math.max(0, Math.min(1, v.volume + (val || 0)));
              if (v.volume > 0) {
                isMutedByCommand = false;
                v.muted = false;
              }
              showHud('🔊', Math.round(v.volume * 100) + '%');
            } else if (action === 'back') {
              if (v.style.display !== 'none' && !v.paused) {
                v.pause();
                v.style.display = 'none';
                ambient.style.display = 'flex';
                showHud('⏹', 'Standby');
              }
            } else if (action === 'menu') {
              osd.classList.contains('visible') ? osd.classList.remove('visible') : showOsd();
            }
            reportStatus();
          };
        </script>
        </body>
        </html>
    """.trimIndent()
}
EOF

# ==================== MODERN ERGONOMIC REMOTE UI (:app) ====================
cat << 'EOF' > app/src/main/java/com/example/lancast/MainActivity.kt
package com.example.lancast

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import android.speech.RecognizerIntent
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.Crossfade
import androidx.compose.animation.core.tween
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

// ==================== GOOGLE TV SOFT COLOR SYSTEM ====================
val GtvBackground = Color(0xFF0F131C)        // Deep warm charcoal slate
val GtvSurface = Color(0xFF181D2A)           // Primary card container
val GtvSurfaceVariant = Color(0xFF202738)    // Secondary elevated container
val GtvBorder = Color(0xFF283248)            // Subtle borders & divider lines
val GtvPrimary = Color(0xFF8AB4F8)           // Google TV periwinkle blue
val GtvOnPrimary = Color(0xFF0A1329)         // High contrast text/icon on primary
val GtvSecondary = Color(0xFFA8C7FA)         // Soft secondary blue
val GtvTextPrimary = Color(0xFFF1F5F9)       // Main title text
val GtvTextSecondary = Color(0xFF94A3B8)     // Muted labels & timecodes
val GtvTextTertiary = Color(0xFF64748B)      // Inactive icons & subtle hints
val GtvSuccess = Color(0xFF34D399)           // Connected indicator green
val GtvWarning = Color(0xFFFBBF24)           // Buffering / amber
val GtvError = Color(0xFFF87171)             // Muted coral red

class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val serviceIntent = Intent(this, CastServerService::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) startForegroundService(serviceIntent)
        else startService(serviceIntent)

        val sharedUri: Uri? = if (intent?.action == Intent.ACTION_SEND) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
            } else {
                @Suppress("DEPRECATION")
                intent.getParcelableExtra(Intent.EXTRA_STREAM)
            }
        } else null

        if (sharedUri != null) {
            try {
                grantUriPermission(packageName, sharedUri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            } catch (_: Exception) {}

            val sendIntent = Intent(this, CastServerService::class.java).apply {
                data = sharedUri
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) startForegroundService(sendIntent)
            else startService(sendIntent)

            CastServerService.currentVideoUri = sharedUri
            CastServerService.currentVideoTitle = getVideoName(this, sharedUri)
            CastServerService.pushCommand("load", 0.0, CastServerService.currentVideoTitle)
        }

        DeviceRemote.init(this)

        setContent {
            val luxuryDarkScheme = darkColorScheme(
                primary = GtvPrimary,
                onPrimary = GtvOnPrimary,
                primaryContainer = GtvSurfaceVariant,
                onPrimaryContainer = GtvSecondary,
                secondary = GtvSecondary,
                background = GtvBackground,
                surface = GtvSurface,
                onSurface = GtvTextPrimary,
                surfaceVariant = GtvSurfaceVariant,
                onSurfaceVariant = GtvTextSecondary
            )

            MaterialTheme(colorScheme = luxuryDarkScheme) {
                Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {
                    VdoMainScreen(initialUri = sharedUri)
                }
            }
        }
    }
}

fun getVideoName(context: Context, uri: Uri): String {
    var name = "Video"
    try {
        context.contentResolver.query(uri, null, null, null, null)?.use { cursor ->
            val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
            if (nameIndex != -1 && cursor.moveToFirst()) {
                name = cursor.getString(nameIndex) ?: "Video"
            }
        }
    } catch (_: Exception) {}
    return name
}

fun formatTime(seconds: Double): String {
    if (seconds.isNaN() || seconds < 0) return "00:00"
    val totalSec = seconds.toLong()
    val m = totalSec / 60
    val s = totalSec % 60
    return String.format(java.util.Locale.US, "%02d:%02d", m, s)
}

fun getLocalWifiIp(context: Context): String {
    try {
        val wifiManager = context.applicationContext.getSystemService(Context.WIFI_SERVICE) as? WifiManager
        val ipInt = wifiManager?.connectionInfo?.ipAddress ?: 0
        if (ipInt != 0) {
            return String.format(
                java.util.Locale.US,
                "%d.%d.%d.%d",
                ipInt and 0xff,
                ipInt shr 8 and 0xff,
                ipInt shr 16 and 0xff,
                ipInt shr 24 and 0xff
            )
        }
    } catch (_: Exception) {}
    return "192.168.x.x"
}

@Composable
fun VdoMainScreen(initialUri: Uri?) {
    val context = LocalContext.current
    val haptic = LocalHapticFeedback.current
    var selectedTab by remember { mutableIntStateOf(0) } // 0 = Player, 1 = TV Remote
    var selectedUri by remember { mutableStateOf(initialUri ?: CastServerService.currentVideoUri) }
    var showInfoDialog by remember { mutableStateOf(false) }

    val tvStatus = CastServerService.tvStatus
    val isConnected = tvStatus.status != "idle"
    val deviceMode = DeviceRemote.isDeviceMode
    val pillConnected = if (deviceMode) DeviceRemote.isConnected else isConnected
    val pillLabel = when {
        deviceMode && DeviceRemote.isConnected -> "TX3 Linked"
        deviceMode -> "TX3 Offline"
        isConnected -> "VDO TV"
        else -> "Wi-Fi Ready"
    }

    val picker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.PickVisualMedia()
    ) { uri ->
        if (uri != null) {
            try {
                context.grantUriPermission(context.packageName, uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            } catch (_: Exception) {}
            try {
                context.contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            } catch (_: Exception) {}

            val serviceIntent = Intent(context, CastServerService::class.java).apply {
                data = uri
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(serviceIntent)
            } else {
                context.startService(serviceIntent)
            }

            selectedUri = uri
            CastServerService.currentVideoUri = uri
            val title = getVideoName(context, uri)
            CastServerService.currentVideoTitle = title
            CastServerService.pushCommand("load", 0.0, title)
        }
    }

    if (showInfoDialog) {
        AlertDialog(
            onDismissRequest = { showInfoDialog = false },
            title = { Text("VDO Cast Link Status", fontWeight = FontWeight.Bold) },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text("Phone Wi-Fi IP: ${getLocalWifiIp(context)}:5050", fontWeight = FontWeight.SemiBold)
                    Text("Receiver: VDO TV")
                    Text("Connection: ${if (isConnected) "Live Synced with TV" else "Standby (Waiting for TV)"}")
                    Divider(color = GtvBorder)
                    Text("Ensure your TV or Android TV box is open on VDO TV and connected to the same Wi-Fi network.", style = MaterialTheme.typography.bodySmall, color = GtvTextSecondary)
                }
            },
            confirmButton = {
                TextButton(onClick = { showInfoDialog = false }) { Text("Done", fontWeight = FontWeight.Bold) }
            }
        )
    }

    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            ModernTopAppBar(
                selectedTab = selectedTab,
                isConnected = pillConnected,
                statusLabel = pillLabel,
                onInfoClick = { if (deviceMode) selectedTab = 1 else showInfoDialog = true },
                onStandbyClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_POWER) else CastServerService.pushCommand("stop")
                }
            )
        },
        bottomBar = {
            NavigationBar(
                containerColor = GtvBackground,
                tonalElevation = 8.dp,
                modifier = Modifier.clip(RoundedCornerShape(topStart = 20.dp, topEnd = 20.dp))
            ) {
                NavigationBarItem(
                    selected = selectedTab == 0,
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        selectedTab = 0
                    },
                    icon = { Icon(Icons.Default.PlayCircle, contentDescription = "Player", modifier = Modifier.size(24.dp)) },
                    label = { Text("Player", fontWeight = if (selectedTab == 0) FontWeight.Bold else FontWeight.Normal) },
                    colors = NavigationBarItemDefaults.colors(
                        selectedIconColor = GtvOnPrimary,
                        selectedTextColor = GtvPrimary,
                        indicatorColor = GtvPrimary,
                        unselectedIconColor = GtvTextTertiary,
                        unselectedTextColor = GtvTextTertiary
                    )
                )
                NavigationBarItem(
                    selected = selectedTab == 1,
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        selectedTab = 1
                    },
                    icon = { Icon(Icons.Default.SettingsRemote, contentDescription = "TV Remote", modifier = Modifier.size(24.dp)) },
                    label = { Text("TV Remote", fontWeight = if (selectedTab == 1) FontWeight.Bold else FontWeight.Normal) },
                    colors = NavigationBarItemDefaults.colors(
                        selectedIconColor = GtvOnPrimary,
                        selectedTextColor = GtvPrimary,
                        indicatorColor = GtvPrimary,
                        unselectedIconColor = GtvTextTertiary,
                        unselectedTextColor = GtvTextTertiary
                    )
                )
            }
        }
    ) { innerPadding ->
        Box(modifier = Modifier.fillMaxSize().padding(innerPadding)) {
            Crossfade(targetState = selectedTab, animationSpec = tween(220), label = "TabSwitch") { tab ->
                when (tab) {
                    0 -> PlayerScreen(
                        selectedUri = selectedUri,
                        tvStatus = tvStatus,
                        onSelectVideo = { picker.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.VideoOnly)) }
                    )
                    1 -> RemoteScreen(
                        tvStatus = tvStatus,
                        isConnected = isConnected
                    )
                }
            }
        }
    }
}

@Composable
fun ModernTopAppBar(
    selectedTab: Int,
    isConnected: Boolean,
    statusLabel: String,
    onInfoClick: () -> Unit,
    onStandbyClick: () -> Unit
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 20.dp, vertical = 12.dp),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(38.dp)
                    .clip(CircleShape)
                    .background(Brush.linearGradient(listOf(GtvPrimary, Color(0xFF4285F4)))),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    if (selectedTab == 0) Icons.Default.PlayCircle else Icons.Default.SettingsRemote,
                    contentDescription = null,
                    tint = GtvOnPrimary,
                    modifier = Modifier.size(20.dp)
                )
            }
            Column {
                Text(
                    if (selectedTab == 0) "VDO Player" else "VDO TV Remote",
                    style = MaterialTheme.typography.titleMedium,
                    fontWeight = FontWeight.Bold,
                    letterSpacing = (-0.5).sp
                )
                Text("VDO Cast Suite", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }

        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
            Surface(
                shape = RoundedCornerShape(20.dp),
                color = if (isConnected) GtvSuccess.copy(alpha = 0.15f) else GtvBorder,
                border = BorderStroke(1.dp, if (isConnected) GtvSuccess.copy(alpha = 0.4f) else GtvBorder),
                modifier = Modifier.clickable { onInfoClick() }
            ) {
                Row(
                    modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    Box(
                        modifier = Modifier
                            .size(7.dp)
                            .clip(CircleShape)
                            .background(if (isConnected) GtvSuccess else GtvPrimary)
                    )
                    Text(
                        statusLabel,
                        style = MaterialTheme.typography.labelSmall,
                        fontWeight = FontWeight.SemiBold,
                        color = if (isConnected) GtvSuccess else GtvPrimary
                    )
                }
            }

            FilledTonalIconButton(
                onClick = onStandbyClick,
                modifier = Modifier.size(36.dp),
                colors = IconButtonDefaults.filledTonalIconButtonColors(
                    containerColor = GtvBorder,
                    contentColor = GtvError
                )
            ) {
                Icon(Icons.Default.PowerSettingsNew, contentDescription = "TV Standby", modifier = Modifier.size(18.dp))
            }
        }
    }
}

// ==================== SCREEN 1: DEDICATED MEDIA PLAYER ====================
@Composable
fun PlayerScreen(
    selectedUri: Uri?,
    tvStatus: TvPlaybackState,
    onSelectVideo: () -> Unit
) {
    val haptic = LocalHapticFeedback.current
    val scrollState = rememberScrollState()

    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(scrollState)
            .padding(horizontal = 20.dp, vertical = 10.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        NowPlayingCard(
            title = if (tvStatus.title.isNotEmpty()) tvStatus.title else CastServerService.currentVideoTitle,
            status = tvStatus.status,
            currentTime = tvStatus.currentTime,
            duration = tvStatus.duration
        )

        HeroTransportRow(
            isPlaying = tvStatus.status == "playing",
            onToggle = {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                CastServerService.pushCommand("toggle")
            },
            onSeek = { offset ->
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                CastServerService.pushCommand("seekRelative", offset)
            }
        )

        VolumeCapsuleCard(volume = tvStatus.volume, isMuted = tvStatus.muted)

        QuickModifiersCard(currentSpeed = tvStatus.playbackRate, currentAspect = tvStatus.aspectRatio)

        Button(
            onClick = onSelectVideo,
            modifier = Modifier.fillMaxWidth().height(54.dp),
            shape = RoundedCornerShape(16.dp),
            colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.primary)
        ) {
            Icon(Icons.Default.VideoLibrary, contentDescription = null, tint = GtvOnPrimary, modifier = Modifier.size(20.dp))
            Spacer(Modifier.width(10.dp))
            Text(
                if (selectedUri == null) "Select Video to Cast" else "Change Video",
                fontWeight = FontWeight.Bold,
                fontSize = 16.sp,
                color = GtvOnPrimary
            )
        }

        Spacer(Modifier.height(8.dp))
    }
}

@Composable
fun NowPlayingCard(
    title: String,
    status: String,
    currentTime: Double,
    duration: Double
) {
    var isDragging by remember { mutableStateOf(false) }
    var dragVal by remember { mutableFloatStateOf(0f) }

    val effectiveTime = if (isDragging) dragVal.toDouble() else currentTime
    val maxDuration = if (duration > 0) duration.toFloat() else 1f

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, GtvBorder),
        shape = RoundedCornerShape(22.dp)
    ) {
        Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column(modifier = Modifier.weight(1f)) {
                    Text(
                        text = title.ifEmpty { "Select a video to stream" },
                        style = MaterialTheme.typography.titleMedium,
                        fontWeight = FontWeight.Bold,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )
                    Text(
                        text = if (duration > 0) "Total length: ${formatTime(duration)}" else "No active stream",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }

                Surface(
                    shape = RoundedCornerShape(10.dp),
                    color = when (status) {
                        "playing" -> GtvPrimary.copy(alpha = 0.15f)
                        "paused" -> GtvWarning.copy(alpha = 0.15f)
                        "buffering" -> GtvSecondary.copy(alpha = 0.15f)
                        else -> GtvBorder
                    }
                ) {
                    Text(
                        text = status.uppercase(),
                        modifier = Modifier.padding(horizontal = 10.dp, vertical = 4.dp),
                        style = MaterialTheme.typography.labelSmall,
                        fontWeight = FontWeight.Bold,
                        color = when (status) {
                            "playing" -> GtvPrimary
                            "paused" -> GtvWarning
                            "buffering" -> GtvSecondary
                            else -> GtvTextTertiary
                        }
                    )
                }
            }

            Slider(
                value = effectiveTime.toFloat().coerceIn(0f, maxDuration),
                onValueChange = {
                    isDragging = true
                    dragVal = it
                },
                onValueChangeFinished = {
                    isDragging = false
                    CastServerService.pushCommand("seekAbsolute", dragVal.toDouble())
                },
                valueRange = 0f..maxDuration,
                enabled = duration > 0,
                colors = SliderDefaults.colors(
                    thumbColor = GtvPrimary,
                    activeTrackColor = GtvPrimary,
                    inactiveTrackColor = GtvBorder
                )
            )

            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                Text(formatTime(effectiveTime), style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.Bold, color = GtvPrimary)
                if (duration > 0) {
                    Text("-${formatTime(duration - effectiveTime)}", style = MaterialTheme.typography.labelSmall, color = GtvTextTertiary)
                }
                Text(formatTime(duration), style = MaterialTheme.typography.labelMedium, color = GtvTextSecondary)
            }
        }
    }
}

@Composable
fun HeroTransportRow(
    isPlaying: Boolean,
    onToggle: () -> Unit,
    onSeek: (Double) -> Unit
) {
    Row(
        modifier = Modifier.fillMaxWidth().padding(vertical = 4.dp),
        horizontalArrangement = Arrangement.SpaceEvenly,
        verticalAlignment = Alignment.CenterVertically
    ) {
        FilledTonalIconButton(
            onClick = { onSeek(-30.0) },
            modifier = Modifier.size(50.dp),
            shape = CircleShape,
            colors = IconButtonDefaults.filledTonalIconButtonColors(containerColor = GtvSurfaceVariant, contentColor = GtvTextSecondary)
        ) {
            Icon(Icons.Default.Replay30, "-30s", modifier = Modifier.size(24.dp))
        }

        FilledTonalIconButton(
            onClick = { onSeek(-10.0) },
            modifier = Modifier.size(54.dp),
            shape = CircleShape,
            colors = IconButtonDefaults.filledTonalIconButtonColors(containerColor = GtvSurfaceVariant, contentColor = GtvPrimary)
        ) {
            Icon(Icons.Default.Replay10, "-10s", modifier = Modifier.size(26.dp))
        }

        FilledIconButton(
            onClick = onToggle,
            modifier = Modifier.size(74.dp),
            shape = CircleShape,
            colors = IconButtonDefaults.filledIconButtonColors(containerColor = GtvPrimary)
        ) {
            Icon(
                if (isPlaying) Icons.Default.Pause else Icons.Default.PlayArrow,
                contentDescription = "Play/Pause",
                tint = GtvOnPrimary,
                modifier = Modifier.size(40.dp)
            )
        }

        FilledTonalIconButton(
            onClick = { onSeek(10.0) },
            modifier = Modifier.size(54.dp),
            shape = CircleShape,
            colors = IconButtonDefaults.filledTonalIconButtonColors(containerColor = GtvSurfaceVariant, contentColor = GtvPrimary)
        ) {
            Icon(Icons.Default.Forward10, "+10s", modifier = Modifier.size(26.dp))
        }

        FilledTonalIconButton(
            onClick = { onSeek(30.0) },
            modifier = Modifier.size(50.dp),
            shape = CircleShape,
            colors = IconButtonDefaults.filledTonalIconButtonColors(containerColor = GtvSurfaceVariant, contentColor = GtvTextSecondary)
        ) {
            Icon(Icons.Default.Forward30, "+30s", modifier = Modifier.size(24.dp))
        }
    }
}

@Composable
fun VolumeCapsuleCard(volume: Float, isMuted: Boolean) {
    val haptic = LocalHapticFeedback.current

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, GtvBorder),
        shape = RoundedCornerShape(20.dp)
    ) {
        Column(modifier = Modifier.padding(18.dp)) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text("TV Audio Volume", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                Text(
                    if (isMuted) "MUTED" else "${(volume * 100).toInt()}%",
                    style = MaterialTheme.typography.titleSmall,
                    fontWeight = FontWeight.ExtraBold,
                    color = if (isMuted) GtvError else GtvPrimary
                )
            }
            Spacer(Modifier.height(6.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                IconButton(onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    CastServerService.pushCommand("mute")
                }) {
                    Icon(
                        if (isMuted) Icons.Default.VolumeOff else Icons.Default.VolumeUp,
                        contentDescription = "Mute",
                        tint = if (isMuted) GtvError else GtvPrimary
                    )
                }
                Slider(
                    value = volume,
                    onValueChange = { CastServerService.pushCommand("setVolume", it.toDouble()) },
                    valueRange = 0f..1f,
                    modifier = Modifier.weight(1f),
                    colors = SliderDefaults.colors(
                        thumbColor = if (isMuted) GtvError else GtvPrimary,
                        activeTrackColor = if (isMuted) GtvError else GtvPrimary,
                        inactiveTrackColor = GtvBorder
                    )
                )
            }
        }
    }
}

@Composable
fun QuickModifiersCard(currentSpeed: Float, currentAspect: String) {
    val haptic = LocalHapticFeedback.current

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, GtvBorder),
        shape = RoundedCornerShape(20.dp)
    ) {
        Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Column {
                Text("Playback Speed", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, color = GtvTextSecondary)
                Spacer(Modifier.height(6.dp))
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    val speeds = listOf(0.75f, 1.0f, 1.25f, 1.5f, 2.0f)
                    speeds.forEach { sp ->
                        val isSelected = (currentSpeed - sp).let { if (it < 0) -it else it } < 0.05f
                        FilterChip(
                            selected = isSelected,
                            onClick = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                CastServerService.pushCommand("setSpeed", sp.toDouble())
                            },
                            label = { Text("${sp}x", fontSize = 12.sp) },
                            modifier = Modifier.weight(1f)
                        )
                    }
                }
            }

            Column {
                Text("Screen Aspect Ratio", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, color = GtvTextSecondary)
                Spacer(Modifier.height(6.dp))
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    val aspects = listOf("contain" to "Fit", "cover" to "Fill", "fill" to "Stretch")
                    aspects.forEach { (mode, label) ->
                        val isSelected = currentAspect == mode
                        FilterChip(
                            selected = isSelected,
                            onClick = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                CastServerService.pushCommand("setAspect", 0.0, mode)
                            },
                            label = { Text(label, fontSize = 12.sp) },
                            modifier = Modifier.weight(1f)
                        )
                    }
                }
            }

            Column {
                Text("Audio & Subtitles", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, color = GtvTextSecondary)
                Spacer(Modifier.height(6.dp))
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    OutlinedButton(
                        onClick = {
                            haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                            CastServerService.pushCommand("cycleAudio")
                        },
                        shape = RoundedCornerShape(14.dp),
                        border = BorderStroke(1.dp, GtvBorder),
                        modifier = Modifier.weight(1f)
                    ) { Text("🔊 Audio Track", fontSize = 12.sp) }
                    OutlinedButton(
                        onClick = {
                            haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                            CastServerService.pushCommand("cycleSubtitle")
                        },
                        shape = RoundedCornerShape(14.dp),
                        border = BorderStroke(1.dp, GtvBorder),
                        modifier = Modifier.weight(1f)
                    ) { Text("💬 Subtitles", fontSize = 12.sp) }
                }
                Spacer(Modifier.height(4.dp))
                OutlinedButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        CastServerService.pushCommand("tracks")
                    },
                    shape = RoundedCornerShape(14.dp),
                    border = BorderStroke(1.dp, GtvBorder),
                    modifier = Modifier.fillMaxWidth()
                ) { Text("Open track menu on TV", fontSize = 12.sp) }
            }
        }
    }
}

// ==================== SCREEN 2: DEDICATED TV REMOTE CONTROLLER ====================
@Composable
fun RemoteScreen(
    tvStatus: TvPlaybackState,
    isConnected: Boolean
) {
    val haptic = LocalHapticFeedback.current
    val context = LocalContext.current
    val scrollState = rememberScrollState()
    var showKeyboardDialog by remember { mutableStateOf(false) }
    var controlMode by remember { mutableStateOf("dpad") } // "dpad" or "trackpad"
    val deviceMode = DeviceRemote.isDeviceMode

    // Speech-to-Text Recognition Launcher (Feature 4: Voice Search)
    val speechLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.StartActivityForResult()
    ) { result ->
        if (result.resultCode == Activity.RESULT_OK) {
            val matches = result.data?.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)
            val spokenText = matches?.firstOrNull()
            if (!spokenText.isNullOrBlank()) {
                if (DeviceRemote.isDeviceMode) DeviceRemote.text(spokenText, pressEnter = true)
                else CastServerService.pushCommand("typeAndEnter", 0.0, spokenText)
                Toast.makeText(context, "Voice Search sent: \"$spokenText\"", Toast.LENGTH_SHORT).show()
            }
        }
    }

    val startVoiceRecognition = {
        try {
            val intent = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
                putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                putExtra(RecognizerIntent.EXTRA_PROMPT, "Speak search query or movie title for TV...")
            }
            speechLauncher.launch(intent)
        } catch (_: Exception) {
            Toast.makeText(context, "Voice recognition not available on this device", Toast.LENGTH_SHORT).show()
        }
    }

    if (showKeyboardDialog) {
        var textInput by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showKeyboardDialog = false },
            title = {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Icon(Icons.Default.Keyboard, contentDescription = null, tint = GtvPrimary)
                    Text("Type on TV", fontWeight = FontWeight.Bold)
                }
            },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(14.dp)) {
                    Text(
                        if (deviceMode) "Focus a search box on the TX3 first, then type here (English letters/numbers):" else "Type movie title, search query, or paste link to send to your TV:",
                        style = MaterialTheme.typography.bodySmall,
                        color = GtvTextSecondary
                    )

                    OutlinedTextField(
                        value = textInput,
                        onValueChange = { textInput = it },
                        placeholder = { Text("Search YouTube, Netflix, or web...") },
                        modifier = Modifier.fillMaxWidth(),
                        shape = RoundedCornerShape(12.dp),
                        trailingIcon = {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                IconButton(onClick = { startVoiceRecognition() }) {
                                    Icon(Icons.Default.Mic, contentDescription = "Voice Dictate", tint = GtvPrimary)
                                }
                                if (textInput.isNotEmpty()) {
                                    IconButton(onClick = { textInput = "" }) {
                                        Icon(Icons.Default.Clear, contentDescription = "Clear")
                                    }
                                }
                            }
                        },
                        colors = OutlinedTextFieldDefaults.colors(
                            focusedBorderColor = GtvPrimary,
                            unfocusedBorderColor = GtvBorder,
                            cursorColor = GtvPrimary
                        )
                    )

                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                        OutlinedButton(
                            onClick = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_DEL) else CastServerService.pushCommand("key", 0.0, "backspace")
                                if (textInput.isNotEmpty()) textInput = textInput.dropLast(1)
                            },
                            shape = RoundedCornerShape(10.dp),
                            contentPadding = PaddingValues(horizontal = 12.dp, vertical = 6.dp)
                        ) {
                            Icon(Icons.Default.Backspace, contentDescription = "Delete", modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(4.dp))
                            Text("Delete", fontSize = 12.sp)
                        }

                        OutlinedButton(
                            onClick = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_SPACE) else CastServerService.pushCommand("key", 0.0, "space")
                                textInput += " "
                            },
                            shape = RoundedCornerShape(10.dp),
                            contentPadding = PaddingValues(horizontal = 12.dp, vertical = 6.dp)
                        ) {
                            Text("Space", fontSize = 12.sp)
                        }

                        OutlinedButton(
                            onClick = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                if (deviceMode) DeviceRemote.clearText() else CastServerService.pushCommand("key", 0.0, "clear")
                                textInput = ""
                            },
                            shape = RoundedCornerShape(10.dp),
                            contentPadding = PaddingValues(horizontal = 12.dp, vertical = 6.dp)
                        ) {
                            Text("Clear", fontSize = 12.sp)
                        }
                    }
                }
            },
            confirmButton = {
                Button(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        if (textInput.isNotBlank()) {
                            if (deviceMode) DeviceRemote.text(textInput, pressEnter = true)
                            else CastServerService.pushCommand("typeAndEnter", 0.0, textInput)
                            showKeyboardDialog = false
                        }
                    },
                    colors = ButtonDefaults.buttonColors(containerColor = GtvPrimary),
                    shape = RoundedCornerShape(10.dp)
                ) {
                    Icon(Icons.Default.Search, contentDescription = null, tint = GtvOnPrimary, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(6.dp))
                    Text("Send & Search", fontWeight = FontWeight.Bold, color = GtvOnPrimary)
                }
            },
            dismissButton = {
                TextButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        if (textInput.isNotBlank()) {
                            if (deviceMode) DeviceRemote.text(textInput)
                            else CastServerService.pushCommand("type", 0.0, textInput)
                        }
                    }
                ) {
                    Text("Type Only", color = GtvPrimary)
                }
            }
        )
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(scrollState)
            .padding(horizontal = 20.dp, vertical = 10.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // Remote target: VDO TV app vs. direct TX3 control (ADB over Wi-Fi)
        RemoteTargetSelector(
            isDeviceMode = deviceMode,
            onChange = { DeviceRemote.changeMode(if (it) DeviceRemote.MODE_DEVICE else DeviceRemote.MODE_VDO) }
        )

        if (deviceMode) {
            DeviceConnectionCard()
        } else
        // TV Live Status Feedback Strip
        Surface(
            shape = RoundedCornerShape(16.dp),
            color = GtvSurface,
            border = BorderStroke(1.dp, GtvBorder),
            modifier = Modifier.fillMaxWidth()
        ) {
            Row(
                modifier = Modifier.padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(
                        modifier = Modifier
                            .size(8.dp)
                            .clip(CircleShape)
                            .background(if (isConnected) GtvSuccess else GtvPrimary)
                    )
                    Text(
                        if (isConnected) "VDO TV • LIVE SYNC" else "TV STANDBY",
                        style = MaterialTheme.typography.labelMedium,
                        fontWeight = FontWeight.Bold,
                        color = if (isConnected) GtvSuccess else GtvPrimary
                    )
                }
                Text(
                    if (tvStatus.duration > 0) "${formatTime(tvStatus.currentTime)} / ${formatTime(tvStatus.duration)}" else "Ready",
                    style = MaterialTheme.typography.labelMedium,
                    color = GtvTextSecondary
                )
            }
        }

        // Top Utility Toolbar (Voice Search, Type on TV, TV Menu OSD, Mute)
        Row(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 6.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            // Feature 4: Voice Search Button
            FilledTonalIconButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    startVoiceRecognition()
                },
                modifier = Modifier.size(50.dp),
                shape = CircleShape,
                colors = IconButtonDefaults.filledTonalIconButtonColors(
                    containerColor = GtvSurfaceVariant,
                    contentColor = GtvPrimary
                )
            ) {
                Icon(Icons.Default.Mic, contentDescription = "Voice Search", modifier = Modifier.size(24.dp))
            }

            // Keyboard Type on TV Button
            FilledTonalIconButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    showKeyboardDialog = true
                },
                modifier = Modifier.size(50.dp),
                shape = CircleShape,
                colors = IconButtonDefaults.filledTonalIconButtonColors(
                    containerColor = GtvSurfaceVariant,
                    contentColor = GtvSecondary
                )
            ) {
                Icon(Icons.Default.Keyboard, contentDescription = "Type on TV", modifier = Modifier.size(24.dp))
            }

            // TV Menu OSD Button
            FilledTonalIconButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_MENU) else CastServerService.pushCommand("menu")
                },
                modifier = Modifier.size(50.dp),
                shape = CircleShape,
                colors = IconButtonDefaults.filledTonalIconButtonColors(
                    containerColor = GtvSurfaceVariant,
                    contentColor = GtvPrimary
                )
            ) {
                Icon(Icons.Default.Menu, contentDescription = "TV Menu OSD", modifier = Modifier.size(24.dp))
            }

            // TV Mute Button
            FilledTonalIconButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_VOLUME_MUTE) else CastServerService.pushCommand("mute")
                },
                modifier = Modifier.size(50.dp),
                shape = CircleShape,
                colors = IconButtonDefaults.filledTonalIconButtonColors(
                    containerColor = GtvSurfaceVariant,
                    contentColor = if (!deviceMode && tvStatus.muted) GtvError else GtvWarning
                )
            ) {
                Icon(
                    if (!deviceMode && tvStatus.muted) Icons.Default.VolumeOff else Icons.Default.VolumeUp,
                    contentDescription = "Mute",
                    modifier = Modifier.size(24.dp)
                )
            }
        }

        // Feature 1: TV Navigation Cluster (Home, Back, Menu, Standby)
        if (deviceMode) {
            NavigationCluster(
                onHome = { DeviceRemote.key(DeviceRemote.KEY_HOME) },
                onBack = { DeviceRemote.key(DeviceRemote.KEY_BACK) },
                onMenu = { DeviceRemote.key(DeviceRemote.KEY_MENU) },
                onStandby = { DeviceRemote.key(DeviceRemote.KEY_POWER) },
                standbyLabel = "Power"
            )
        } else {
            NavigationCluster(
                onHome = { CastServerService.pushCommand("home") },
                onBack = { CastServerService.pushCommand("back") },
                onMenu = { CastServerService.pushCommand("menu") },
                onStandby = { CastServerService.pushCommand("stop") }
            )
        }

        // Feature 2: Controller Mode Selector (D-Pad Wheel vs. Gesture Trackpad)
        RemoteModeSelector(
            currentMode = controlMode,
            onModeChange = { controlMode = it }
        )

        // Center Controller Section (D-Pad Wheel OR Smooth Swipe Trackpad)
        if (deviceMode) {
            val sendNav: (String) -> Unit = { cmd ->
                when (cmd) {
                    "up" -> DeviceRemote.key(DeviceRemote.KEY_DPAD_UP)
                    "down" -> DeviceRemote.key(DeviceRemote.KEY_DPAD_DOWN)
                    "left" -> DeviceRemote.key(DeviceRemote.KEY_DPAD_LEFT)
                    "right" -> DeviceRemote.key(DeviceRemote.KEY_DPAD_RIGHT)
                    "ok" -> DeviceRemote.key(DeviceRemote.KEY_DPAD_CENTER)
                }
            }
            if (controlMode == "dpad") {
                TactileRemoteWheel(onCommand = sendNav)
            } else {
                GestureTrackpad(
                    onCommand = sendNav,
                    onSeekRelative = {},
                    onVolumeRelative = {},
                    navMode = true
                )
            }
        } else if (controlMode == "dpad") {
            TactileRemoteWheel(onCommand = { cmd ->
                when (cmd) {
                    "up" -> CastServerService.pushCommand("seekRelative", 30.0)
                    "down" -> CastServerService.pushCommand("seekRelative", -30.0)
                    "left" -> CastServerService.pushCommand("seekRelative", -10.0)
                    "right" -> CastServerService.pushCommand("seekRelative", 10.0)
                    "ok" -> CastServerService.pushCommand("toggle")
                }
            })
        } else {
            GestureTrackpad(
                onCommand = { cmd -> CastServerService.pushCommand(cmd) },
                onSeekRelative = { offset -> CastServerService.pushCommand("seekRelative", offset) },
                onVolumeRelative = { delta -> CastServerService.pushCommand("volumeRelative", delta) }
            )
        }

        // Hardware-Style Dual Rocker Capsules (Volume & Seek)
        HardwareRockersRow(
            volume = tvStatus.volume,
            isMuted = !deviceMode && tvStatus.muted,
            onVolumeChange = { delta ->
                if (deviceMode) DeviceRemote.key(if (delta > 0) DeviceRemote.KEY_VOLUME_UP else DeviceRemote.KEY_VOLUME_DOWN)
                else CastServerService.pushCommand("volumeRelative", delta)
            },
            onSeekRelative = { offset ->
                if (deviceMode) DeviceRemote.key(if (offset > 0) DeviceRemote.KEY_MEDIA_FAST_FORWARD else DeviceRemote.KEY_MEDIA_REWIND)
                else CastServerService.pushCommand("seekRelative", offset)
            },
            volumeLabel = if (deviceMode) "VOL" else null
        )

        // Bottom Remote Action Row: Back, Hero Play/Pause, Quick Aspect
        Row(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 6.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            OutlinedButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_BACK) else CastServerService.pushCommand("back")
                },
                shape = RoundedCornerShape(14.dp),
                border = BorderStroke(1.dp, GtvBorder),
                modifier = Modifier.height(46.dp)
            ) {
                Icon(Icons.Default.ArrowBack, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(6.dp))
                Text("Back")
            }

            FilledIconButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    if (deviceMode) DeviceRemote.key(DeviceRemote.KEY_MEDIA_PLAY_PAUSE) else CastServerService.pushCommand("toggle")
                },
                modifier = Modifier.size(56.dp),
                shape = CircleShape,
                colors = IconButtonDefaults.filledIconButtonColors(containerColor = GtvPrimary)
            ) {
                Icon(
                    if (!deviceMode && tvStatus.status == "playing") Icons.Default.Pause else Icons.Default.PlayArrow,
                    contentDescription = "Play/Pause",
                    tint = GtvOnPrimary,
                    modifier = Modifier.size(30.dp)
                )
            }

            if (deviceMode) OutlinedButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    DeviceRemote.openSettings()
                },
                shape = RoundedCornerShape(14.dp),
                border = BorderStroke(1.dp, GtvBorder),
                modifier = Modifier.height(46.dp)
            ) {
                Icon(Icons.Default.Settings, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(6.dp))
                Text("Settings")
            } else OutlinedButton(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    val nextAspect = when (tvStatus.aspectRatio) {
                        "contain" -> "cover"
                        "cover" -> "fill"
                        else -> "contain"
                    }
                    CastServerService.pushCommand("setAspect", 0.0, nextAspect)
                },
                shape = RoundedCornerShape(14.dp),
                border = BorderStroke(1.dp, GtvBorder),
                modifier = Modifier.height(46.dp)
            ) {
                Icon(Icons.Default.AspectRatio, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(6.dp))
                Text(when (tvStatus.aspectRatio) {
                    "cover" -> "Fill"
                    "fill" -> "Stretch"
                    else -> "Fit"
                })
            }
        }

        Spacer(Modifier.height(10.dp))
    }
}

// ==================== DIRECT DEVICE REMOTE: TARGET SELECTOR ====================
@Composable
fun RemoteTargetSelector(
    isDeviceMode: Boolean,
    onChange: (Boolean) -> Unit
) {
    val haptic = LocalHapticFeedback.current

    Surface(
        shape = RoundedCornerShape(14.dp),
        color = GtvSurface,
        border = BorderStroke(1.dp, GtvBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(4.dp),
            horizontalArrangement = Arrangement.spacedBy(4.dp)
        ) {
            listOf(false to "VDO TV App", true to "TX3 Direct").forEach { (device, label) ->
                val selected = device == isDeviceMode
                Surface(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        onChange(device)
                    },
                    modifier = Modifier.weight(1f).height(40.dp),
                    shape = RoundedCornerShape(10.dp),
                    color = if (selected) GtvPrimary else Color.Transparent
                ) {
                    Row(
                        modifier = Modifier.fillMaxSize(),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.Center
                    ) {
                        Icon(
                            if (device) Icons.Default.Tv else Icons.Default.Cast,
                            contentDescription = null,
                            modifier = Modifier.size(16.dp),
                            tint = if (selected) GtvOnPrimary else GtvTextSecondary
                        )
                        Spacer(Modifier.width(6.dp))
                        Text(
                            label,
                            style = MaterialTheme.typography.labelMedium,
                            fontWeight = FontWeight.Bold,
                            color = if (selected) GtvOnPrimary else GtvTextSecondary
                        )
                    }
                }
            }
        }
    }
}

// ==================== DIRECT DEVICE REMOTE: CONNECTION & SETUP CARD ====================
@Composable
fun DeviceConnectionCard() {
    val context = LocalContext.current
    val haptic = LocalHapticFeedback.current
    var ipInput by remember { mutableStateOf(DeviceRemote.host) }
    var showSetup by remember { mutableStateOf(DeviceRemote.host.isBlank()) }
    val status = DeviceRemote.status

    val accent = when (status) {
        "connected" -> GtvSuccess
        "error" -> GtvError
        "connecting", "auth" -> GtvWarning
        else -> GtvPrimary
    }
    val title = when (status) {
        "connected" -> "TX3 • CONNECTED"
        "connecting" -> "CONNECTING…"
        "auth" -> "APPROVE ON TV"
        "error" -> "NOT CONNECTED"
        else -> "TX3 • OFFLINE"
    }

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, accent.copy(alpha = 0.4f)),
        shape = RoundedCornerShape(18.dp)
    ) {
        Column(
            modifier = Modifier.padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(
                    modifier = Modifier
                        .size(8.dp)
                        .clip(CircleShape)
                        .background(accent)
                )
                Spacer(Modifier.width(8.dp))
                Text(title, style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.Bold, color = accent)
                Spacer(Modifier.weight(1f))
                TextButton(onClick = { showSetup = !showSetup }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                    Text(if (showSetup) "Hide setup" else "Setup", color = GtvPrimary, fontSize = 12.sp)
                }
            }

            if (DeviceRemote.message.isNotEmpty()) {
                Text(DeviceRemote.message, style = MaterialTheme.typography.bodySmall, color = GtvTextSecondary)
            }

            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = ipInput,
                    onValueChange = { ipInput = it.trim() },
                    label = { Text("TX3 IP address") },
                    placeholder = { Text("192.168.1.50") },
                    singleLine = true,
                    keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Uri),
                    modifier = Modifier.weight(1f),
                    shape = RoundedCornerShape(12.dp),
                    colors = OutlinedTextFieldDefaults.colors(
                        focusedBorderColor = GtvPrimary,
                        unfocusedBorderColor = GtvBorder,
                        cursorColor = GtvPrimary
                    )
                )
                Button(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        DeviceRemote.connect(ipInput)
                    },
                    enabled = status != "connecting" && status != "auth",
                    colors = ButtonDefaults.buttonColors(containerColor = GtvPrimary),
                    shape = RoundedCornerShape(12.dp),
                    modifier = Modifier.height(56.dp)
                ) {
                    Text("Connect", fontWeight = FontWeight.Bold, color = GtvOnPrimary)
                }
            }

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                OutlinedButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        DeviceRemote.scan(getLocalWifiIp(context))
                    },
                    enabled = !DeviceRemote.scanning,
                    shape = RoundedCornerShape(12.dp),
                    border = BorderStroke(1.dp, GtvBorder)
                ) {
                    if (DeviceRemote.scanning) {
                        CircularProgressIndicator(modifier = Modifier.size(16.dp), strokeWidth = 2.dp, color = GtvPrimary)
                    } else {
                        Icon(Icons.Default.Search, contentDescription = null, modifier = Modifier.size(16.dp))
                    }
                    Spacer(Modifier.width(6.dp))
                    Text(if (DeviceRemote.scanning) "Searching…" else "Find TX3")
                }
                if (status == "connected") {
                    TextButton(onClick = { DeviceRemote.disconnect() }) {
                        Text("Disconnect", color = GtvError)
                    }
                }
            }

            if (DeviceRemote.found.isNotEmpty()) {
                Row(
                    modifier = Modifier.horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    DeviceRemote.found.forEach { ip ->
                        Surface(
                            onClick = {
                                ipInput = ip
                                DeviceRemote.connect(ip)
                            },
                            shape = RoundedCornerShape(10.dp),
                            color = GtvSurfaceVariant,
                            border = BorderStroke(1.dp, if (ip == DeviceRemote.host) GtvPrimary else GtvBorder)
                        ) {
                            Row(
                                modifier = Modifier.padding(horizontal = 12.dp, vertical = 8.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Icon(Icons.Default.Tv, contentDescription = null, tint = GtvPrimary, modifier = Modifier.size(14.dp))
                                Spacer(Modifier.width(6.dp))
                                Text(ip, style = MaterialTheme.typography.labelMedium, color = GtvTextPrimary)
                            }
                        }
                    }
                }
            }

            if (showSetup) {
                Divider(color = GtvBorder)
                Text("One-time setup on the TX3 (no app needed on the TV):", style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.Bold, color = GtvTextPrimary)
                listOf(
                    "1. On the TX3 open Settings → Device Preferences → About and click \"Build\" 7 times until it says you are a developer.",
                    "2. Go back to Device Preferences → Developer options and turn on \"USB debugging\" (and \"Network/ADB debugging\" if your firmware shows it).",
                    "3. Note the TX3's IP address from Settings → Network & Internet → your Wi-Fi (phone and TX3 must be on the same Wi-Fi).",
                    "4. Enter the IP above (or tap Find TX3) and press Connect.",
                    "5. The TV shows \"Allow USB debugging?\" — tick \"Always allow from this computer\" and press OK with the TX3's own remote. You only do this once.",
                    "If port 5555 stays closed, your firmware needs network ADB enabled once from a PC: connect by USB and run  adb tcpip 5555"
                ).forEach { line ->
                    Text(line, style = MaterialTheme.typography.bodySmall, color = GtvTextSecondary)
                }
            }
        }
    }
}

// ==================== FEATURE 1: TV NAVIGATION CLUSTER ====================
@Composable
fun NavigationCluster(
    onHome: () -> Unit,
    onBack: () -> Unit,
    onMenu: () -> Unit,
    onStandby: () -> Unit,
    standbyLabel: String = "Standby"
) {
    val haptic = LocalHapticFeedback.current

    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        // Home
        OutlinedButton(
            onClick = {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                onHome()
            },
            modifier = Modifier.weight(1f).height(58.dp),
            shape = RoundedCornerShape(14.dp),
            colors = ButtonDefaults.outlinedButtonColors(
                containerColor = GtvSurfaceVariant,
                contentColor = GtvPrimary
            ),
            border = BorderStroke(1.dp, GtvBorder),
            contentPadding = PaddingValues(2.dp)
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                Icon(Icons.Default.Home, contentDescription = "Home", modifier = Modifier.size(20.dp))
                Spacer(Modifier.height(2.dp))
                Text("Home", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, fontSize = 10.sp)
            }
        }

        // Back
        OutlinedButton(
            onClick = {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                onBack()
            },
            modifier = Modifier.weight(1f).height(58.dp),
            shape = RoundedCornerShape(14.dp),
            colors = ButtonDefaults.outlinedButtonColors(
                containerColor = GtvSurfaceVariant,
                contentColor = GtvTextPrimary
            ),
            border = BorderStroke(1.dp, GtvBorder),
            contentPadding = PaddingValues(2.dp)
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                Icon(Icons.Default.ArrowBack, contentDescription = "Back", modifier = Modifier.size(20.dp))
                Spacer(Modifier.height(2.dp))
                Text("Back", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, fontSize = 10.sp)
            }
        }

        // Menu
        OutlinedButton(
            onClick = {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                onMenu()
            },
            modifier = Modifier.weight(1f).height(58.dp),
            shape = RoundedCornerShape(14.dp),
            colors = ButtonDefaults.outlinedButtonColors(
                containerColor = GtvSurfaceVariant,
                contentColor = GtvSecondary
            ),
            border = BorderStroke(1.dp, GtvBorder),
            contentPadding = PaddingValues(2.dp)
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                Icon(Icons.Default.Menu, contentDescription = "Menu", modifier = Modifier.size(20.dp))
                Spacer(Modifier.height(2.dp))
                Text("Menu", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, fontSize = 10.sp)
            }
        }

        // Standby
        OutlinedButton(
            onClick = {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                onStandby()
            },
            modifier = Modifier.weight(1f).height(58.dp),
            shape = RoundedCornerShape(14.dp),
            colors = ButtonDefaults.outlinedButtonColors(
                containerColor = GtvError.copy(alpha = 0.12f),
                contentColor = GtvError
            ),
            border = BorderStroke(1.dp, GtvError.copy(alpha = 0.35f)),
            contentPadding = PaddingValues(2.dp)
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                Icon(Icons.Default.PowerSettingsNew, contentDescription = standbyLabel, modifier = Modifier.size(20.dp))
                Spacer(Modifier.height(2.dp))
                Text(standbyLabel, style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.SemiBold, fontSize = 10.sp)
            }
        }
    }
}

// ==================== FEATURE 2: REMOTE MODE SELECTOR ====================
@Composable
fun RemoteModeSelector(
    currentMode: String,
    onModeChange: (String) -> Unit
) {
    val haptic = LocalHapticFeedback.current

    Surface(
        shape = RoundedCornerShape(14.dp),
        color = GtvSurface,
        border = BorderStroke(1.dp, GtvBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(4.dp),
            horizontalArrangement = Arrangement.spacedBy(4.dp)
        ) {
            // D-Pad Pill
            Surface(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    onModeChange("dpad")
                },
                modifier = Modifier.weight(1f).height(38.dp),
                shape = RoundedCornerShape(10.dp),
                color = if (currentMode == "dpad") GtvPrimary else Color.Transparent
            ) {
                Row(
                    modifier = Modifier.fillMaxSize(),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.Center
                ) {
                    Icon(
                        Icons.Default.Adjust,
                        contentDescription = null,
                        modifier = Modifier.size(16.dp),
                        tint = if (currentMode == "dpad") GtvOnPrimary else GtvTextSecondary
                    )
                    Spacer(Modifier.width(6.dp))
                    Text(
                        "D-Pad Wheel",
                        style = MaterialTheme.typography.labelMedium,
                        fontWeight = FontWeight.Bold,
                        color = if (currentMode == "dpad") GtvOnPrimary else GtvTextSecondary
                    )
                }
            }

            // Trackpad Pill
            Surface(
                onClick = {
                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                    onModeChange("trackpad")
                },
                modifier = Modifier.weight(1f).height(38.dp),
                shape = RoundedCornerShape(10.dp),
                color = if (currentMode == "trackpad") GtvPrimary else Color.Transparent
            ) {
                Row(
                    modifier = Modifier.fillMaxSize(),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.Center
                ) {
                    Icon(
                        Icons.Default.TouchApp,
                        contentDescription = null,
                        modifier = Modifier.size(16.dp),
                        tint = if (currentMode == "trackpad") GtvOnPrimary else GtvTextSecondary
                    )
                    Spacer(Modifier.width(6.dp))
                    Text(
                        "Swipe Trackpad",
                        style = MaterialTheme.typography.labelMedium,
                        fontWeight = FontWeight.Bold,
                        color = if (currentMode == "trackpad") GtvOnPrimary else GtvTextSecondary
                    )
                }
            }
        }
    }
}

// ==================== FEATURE 2: SMOOTH GESTURE TRACKPAD ====================
@Composable
fun GestureTrackpad(
    onCommand: (String) -> Unit,
    onSeekRelative: (Double) -> Unit,
    onVolumeRelative: (Double) -> Unit,
    navMode: Boolean = false
) {
    val haptic = LocalHapticFeedback.current
    var totalDragX by remember { mutableFloatStateOf(0f) }
    var totalDragY by remember { mutableFloatStateOf(0f) }
    var feedbackText by remember(navMode) { mutableStateOf(if (navMode) "Swipe to move • Tap for OK" else "Swipe to Seek / Vol • Tap for OK") }

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, GtvBorder),
        shape = RoundedCornerShape(26.dp)
    ) {
        Column(
            modifier = Modifier.padding(20.dp).fillMaxWidth(),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Text("Gesture Touchpad", style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.SemiBold, color = GtvTextSecondary)
            Spacer(Modifier.height(14.dp))

            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(200.dp)
                    .clip(RoundedCornerShape(20.dp))
                    .background(GtvSurfaceVariant)
                    .border(1.dp, GtvPrimary.copy(alpha = 0.35f), RoundedCornerShape(20.dp))
                    .pointerInput(navMode) {
                        detectTapGestures(
                            onTap = {
                                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                feedbackText = if (navMode) "🔘 Tap: OK" else "🔘 Tap: Play / Pause"
                                onCommand(if (navMode) "ok" else "toggle")
                            }
                        )
                    }
                    .pointerInput(navMode) {
                        detectDragGestures(
                            onDragStart = {
                                totalDragX = 0f
                                totalDragY = 0f
                            },
                            onDrag = { change, dragAmount ->
                                change.consume()
                                totalDragX += dragAmount.x
                                totalDragY += dragAmount.y

                                val absX = kotlin.math.abs(totalDragX)
                                val absY = kotlin.math.abs(totalDragY)
                                val threshold = 70f

                                if (navMode && (absX > threshold || absY > threshold)) {
                                    haptic.performHapticFeedback(HapticFeedbackType.TextHandleMove)
                                    val dir = if (absX > absY) (if (totalDragX > 0) "right" else "left") else (if (totalDragY > 0) "down" else "up")
                                    feedbackText = when (dir) {
                                        "right" -> "▶ Right"
                                        "left" -> "◀ Left"
                                        "down" -> "▼ Down"
                                        else -> "▲ Up"
                                    }
                                    onCommand(dir)
                                    totalDragX = 0f
                                    totalDragY = 0f
                                } else if (absX > threshold && absX > absY) {
                                    haptic.performHapticFeedback(HapticFeedbackType.TextHandleMove)
                                    if (totalDragX > 0) {
                                        feedbackText = "⏩ Swipe Right: +15s"
                                        onSeekRelative(15.0)
                                    } else {
                                        feedbackText = "⏪ Swipe Left: -15s"
                                        onSeekRelative(-15.0)
                                    }
                                    totalDragX = 0f
                                } else if (absY > threshold && absY > absX) {
                                    haptic.performHapticFeedback(HapticFeedbackType.TextHandleMove)
                                    if (totalDragY < 0) {
                                        feedbackText = "🔊 Swipe Up: Vol +"
                                        onVolumeRelative(0.05)
                                    } else {
                                        feedbackText = "🔉 Swipe Down: Vol −"
                                        onVolumeRelative(-0.05)
                                    }
                                    totalDragY = 0f
                                }
                            },
                            onDragEnd = {
                                totalDragX = 0f
                                totalDragY = 0f
                            }
                        )
                    }
                    .padding(14.dp),
                contentAlignment = Alignment.Center
            ) {
                Column(
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.SpaceBetween,
                    modifier = Modifier.fillMaxSize()
                ) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween
                    ) {
                        Text(if (navMode) "" else "▲ Vol +", style = MaterialTheme.typography.labelSmall, color = GtvTextTertiary, fontSize = 10.sp)
                        Text(if (navMode) "▲ Up" else "👆 Swipe or Tap", style = MaterialTheme.typography.labelSmall, color = GtvPrimary, fontWeight = FontWeight.Bold, fontSize = 11.sp)
                        Text(if (navMode) "" else "▲ Vol +", style = MaterialTheme.typography.labelSmall, color = GtvTextTertiary, fontSize = 10.sp)
                    }

                    Box(
                        modifier = Modifier
                            .size(72.dp)
                            .clip(CircleShape)
                            .background(GtvPrimary.copy(alpha = 0.15f))
                            .border(1.5.dp, GtvPrimary, CircleShape),
                        contentAlignment = Alignment.Center
                    ) {
                        Column(horizontalAlignment = Alignment.CenterHorizontally) {
                            Icon(Icons.Default.TouchApp, contentDescription = null, tint = GtvPrimary, modifier = Modifier.size(24.dp))
                            Text("OK", color = GtvPrimary, fontWeight = FontWeight.Black, fontSize = 11.sp)
                        }
                    }

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text(if (navMode) "◀ Left" else "⏪ −15s", style = MaterialTheme.typography.labelSmall, color = GtvTextTertiary, fontSize = 10.sp)
                        Text(feedbackText, style = MaterialTheme.typography.labelSmall, color = GtvSecondary, fontWeight = FontWeight.Medium, fontSize = 11.sp)
                        Text(if (navMode) "Right ▶" else "+15s ⏩", style = MaterialTheme.typography.labelSmall, color = GtvTextTertiary, fontSize = 10.sp)
                    }
                }
            }
        }
    }
}

// ==================== TACTILE D-PAD WHEEL CONTROLLER ====================
@Composable
fun TactileRemoteWheel(onCommand: (String) -> Unit) {
    val haptic = LocalHapticFeedback.current

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = GtvSurface),
        border = BorderStroke(1.dp, GtvBorder),
        shape = RoundedCornerShape(26.dp)
    ) {
        Column(
            modifier = Modifier.padding(22.dp).fillMaxWidth(),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Text("Directional Navigation Pad", style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.SemiBold, color = GtvTextSecondary)
            Spacer(Modifier.height(14.dp))

            Box(
                modifier = Modifier
                    .size(220.dp)
                    .clip(CircleShape)
                    .background(GtvSurfaceVariant),
                contentAlignment = Alignment.Center
            ) {
                // UP (+30s)
                IconButton(
                    onClick = { haptic.performHapticFeedback(HapticFeedbackType.LongPress); onCommand("up") },
                    modifier = Modifier.align(Alignment.TopCenter).padding(top = 8.dp).size(52.dp)
                ) {
                    Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Up", tint = GtvPrimary, modifier = Modifier.size(34.dp))
                }

                // LEFT (-10s)
                IconButton(
                    onClick = { haptic.performHapticFeedback(HapticFeedbackType.LongPress); onCommand("left") },
                    modifier = Modifier.align(Alignment.CenterStart).padding(start = 8.dp).size(52.dp)
                ) {
                    Icon(Icons.Default.KeyboardArrowLeft, contentDescription = "Left", tint = GtvPrimary, modifier = Modifier.size(34.dp))
                }

                // CENTER OK DISC
                FilledIconButton(
                    onClick = { haptic.performHapticFeedback(HapticFeedbackType.LongPress); onCommand("ok") },
                    modifier = Modifier.size(76.dp),
                    shape = CircleShape,
                    colors = IconButtonDefaults.filledIconButtonColors(containerColor = GtvPrimary)
                ) {
                    Text("OK", fontWeight = FontWeight.ExtraBold, fontSize = 20.sp, color = GtvOnPrimary)
                }

                // RIGHT (+10s)
                IconButton(
                    onClick = { haptic.performHapticFeedback(HapticFeedbackType.LongPress); onCommand("right") },
                    modifier = Modifier.align(Alignment.CenterEnd).padding(end = 8.dp).size(52.dp)
                ) {
                    Icon(Icons.Default.KeyboardArrowRight, contentDescription = "Right", tint = GtvPrimary, modifier = Modifier.size(34.dp))
                }

                // DOWN (-30s)
                IconButton(
                    onClick = { haptic.performHapticFeedback(HapticFeedbackType.LongPress); onCommand("down") },
                    modifier = Modifier.align(Alignment.BottomCenter).padding(bottom = 8.dp).size(52.dp)
                ) {
                    Icon(Icons.Default.KeyboardArrowDown, contentDescription = "Down", tint = GtvPrimary, modifier = Modifier.size(34.dp))
                }
            }
        }
    }
}

@Composable
fun HardwareRockersRow(
    volume: Float,
    isMuted: Boolean,
    onVolumeChange: (Double) -> Unit,
    onSeekRelative: (Double) -> Unit,
    volumeLabel: String? = null
) {
    val haptic = LocalHapticFeedback.current

    Row(
        modifier = Modifier.fillMaxWidth().padding(horizontal = 8.dp),
        horizontalArrangement = Arrangement.SpaceEvenly,
        verticalAlignment = Alignment.CenterVertically
    ) {
        // Volume Rocker Capsule
        Card(
            shape = RoundedCornerShape(26.dp),
            colors = CardDefaults.cardColors(containerColor = GtvSurface),
            border = BorderStroke(1.dp, GtvBorder),
            modifier = Modifier.width(110.dp).height(160.dp)
        ) {
            Column(
                modifier = Modifier.fillMaxSize().padding(vertical = 8.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.SpaceBetween
            ) {
                IconButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        onVolumeChange(0.05)
                    },
                    modifier = Modifier.size(44.dp)
                ) {
                    Icon(Icons.Default.Add, contentDescription = "Vol +", tint = GtvPrimary)
                }

                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                    Icon(
                        if (isMuted) Icons.Default.VolumeOff else Icons.Default.VolumeUp,
                        contentDescription = null,
                        tint = if (isMuted) GtvError else GtvPrimary,
                        modifier = Modifier.size(20.dp)
                    )
                    Text(
                        volumeLabel ?: if (isMuted) "MUTED" else "${(volume * 100).toInt()}%",
                        fontSize = 11.sp,
                        fontWeight = FontWeight.Bold,
                        color = GtvTextSecondary
                    )
                }

                IconButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        onVolumeChange(-0.05)
                    },
                    modifier = Modifier.size(44.dp)
                ) {
                    Icon(Icons.Default.Remove, contentDescription = "Vol -", tint = GtvPrimary)
                }
            }
        }

        // Seek Rocker Capsule
        Card(
            shape = RoundedCornerShape(26.dp),
            colors = CardDefaults.cardColors(containerColor = GtvSurface),
            border = BorderStroke(1.dp, GtvBorder),
            modifier = Modifier.width(110.dp).height(160.dp)
        ) {
            Column(
                modifier = Modifier.fillMaxSize().padding(vertical = 8.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.SpaceBetween
            ) {
                IconButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        onSeekRelative(15.0)
                    },
                    modifier = Modifier.size(44.dp)
                ) {
                    Icon(Icons.Default.FastForward, contentDescription = "FF 15s", tint = GtvSecondary)
                }

                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                    Text("SEEK", fontSize = 11.sp, fontWeight = FontWeight.Bold, color = GtvSecondary)
                    Text("±15s", fontSize = 10.sp, color = GtvTextTertiary)
                }

                IconButton(
                    onClick = {
                        haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                        onSeekRelative(-15.0)
                    },
                    modifier = Modifier.size(44.dp)
                ) {
                    Icon(Icons.Default.FastRewind, contentDescription = "Rew 15s", tint = GtvSecondary)
                }
            }
        }
    }
}
EOF

# ==================== DIRECT DEVICE REMOTE (ADB over Wi-Fi, no TV app needed) ====================
cat << 'EOF' > app/src/main/java/com/example/lancast/AdbClient.kt
package com.example.lancast

import java.io.DataInputStream
import java.io.File
import java.io.IOException
import java.io.OutputStream
import java.math.BigInteger
import java.net.InetSocketAddress
import java.net.Socket
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.security.KeyFactory
import java.security.KeyPair
import java.security.KeyPairGenerator
import java.security.interfaces.RSAPublicKey
import java.security.spec.PKCS8EncodedKeySpec
import java.security.spec.X509EncodedKeySpec
import java.util.concurrent.Semaphore
import java.util.concurrent.TimeUnit
import javax.crypto.Cipher

/**
 * Minimal ADB-over-TCP client (classic port 5555, RSA auth).
 * Lets the phone send key events / text to an Android TV box (e.g. Tanix TX3)
 * without any companion app installed on the box.
 */
class AdbClient(private val keyPair: KeyPair, private val identity: String = "vdo-remote@phone") {

    companion object {
        const val A_CNXN = 0x4e584e43
        const val A_AUTH = 0x48545541
        const val A_OPEN = 0x4e45504f
        const val A_OKAY = 0x59414b4f
        const val A_CLSE = 0x45534c43
        const val A_WRTE = 0x45545257
        const val A_VERSION = 0x01000000
        const val MAX_PAYLOAD = 4096

        const val AUTH_TOKEN = 1
        const val AUTH_SIGNATURE = 2
        const val AUTH_RSAPUBLICKEY = 3

        private const val KEY_BITS = 2048
        private const val KEY_WORDS = KEY_BITS / 32

        // ASN.1 DigestInfo prefix for SHA-1 (adbd verifies the token as a SHA-1 digest)
        private val SHA1_DIGEST_INFO = byteArrayOf(
            0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b, 0x0e,
            0x03, 0x02, 0x1a, 0x05, 0x00, 0x04, 0x14
        )

        fun loadOrCreateKeyPair(dir: File): KeyPair {
            val privFile = File(dir, "adbkey")
            val pubFile = File(dir, "adbkey.pub.der")
            if (privFile.exists() && pubFile.exists()) {
                try {
                    val kf = KeyFactory.getInstance("RSA")
                    val priv = kf.generatePrivate(PKCS8EncodedKeySpec(privFile.readBytes()))
                    val pub = kf.generatePublic(X509EncodedKeySpec(pubFile.readBytes()))
                    return KeyPair(pub, priv)
                } catch (_: Exception) {
                    // fall through and regenerate
                }
            }
            val gen = KeyPairGenerator.getInstance("RSA")
            gen.initialize(KEY_BITS)
            val kp = gen.generateKeyPair()
            privFile.writeBytes(kp.private.encoded)
            pubFile.writeBytes(kp.public.encoded)
            return kp
        }

        /** Android's custom RSAPublicKey struct (see adb's android_pubkey.cpp). */
        fun encodePublicKey(pub: RSAPublicKey): ByteArray {
            val n = pub.modulus
            val r32 = BigInteger.ONE.shiftLeft(32)
            val n0inv = r32.subtract(n.mod(r32).modInverse(r32)).mod(r32)
            val rr = BigInteger.ONE.shiftLeft(KEY_BITS * 2).mod(n)
            val bb = ByteBuffer.allocate(4 + 4 + KEY_WORDS * 4 * 2 + 4).order(ByteOrder.LITTLE_ENDIAN)
            bb.putInt(KEY_WORDS)
            bb.putInt(n0inv.toInt())
            for (i in 0 until KEY_WORDS) bb.putInt(n.shiftRight(32 * i).mod(r32).toInt())
            for (i in 0 until KEY_WORDS) bb.putInt(rr.shiftRight(32 * i).mod(r32).toInt())
            bb.putInt(pub.publicExponent.toInt())
            return bb.array()
        }

        /** RSA PKCS#1 v1.5 signature of the 20-byte token, treated as a SHA-1 digest. */
        fun signToken(kp: KeyPair, token: ByteArray): ByteArray {
            val keyBytes = KEY_BITS / 8
            val block = ByteArray(keyBytes)
            val tailLen = SHA1_DIGEST_INFO.size + token.size
            block[0] = 0x00
            block[1] = 0x01
            for (i in 2 until keyBytes - tailLen - 1) block[i] = 0xFF.toByte()
            block[keyBytes - tailLen - 1] = 0x00
            System.arraycopy(SHA1_DIGEST_INFO, 0, block, keyBytes - tailLen, SHA1_DIGEST_INFO.size)
            System.arraycopy(token, 0, block, keyBytes - token.size, token.size)
            val cipher = Cipher.getInstance("RSA/ECB/NoPadding")
            cipher.init(Cipher.ENCRYPT_MODE, kp.private)
            return cipher.doFinal(block)
        }

        private const val B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

        fun base64(data: ByteArray): String {
            val sb = StringBuilder((data.size + 2) / 3 * 4)
            var i = 0
            while (i < data.size) {
                val b0 = data[i].toInt() and 0xFF
                val b1 = if (i + 1 < data.size) data[i + 1].toInt() and 0xFF else 0
                val b2 = if (i + 2 < data.size) data[i + 2].toInt() and 0xFF else 0
                sb.append(B64[b0 shr 2])
                sb.append(B64[((b0 and 0x03) shl 4) or (b1 shr 4)])
                sb.append(if (i + 1 < data.size) B64[((b1 and 0x0F) shl 2) or (b2 shr 6)] else '=')
                sb.append(if (i + 2 < data.size) B64[b2 and 0x3F] else '=')
                i += 3
            }
            return sb.toString()
        }
    }

    private class Message(val cmd: Int, val arg0: Int, val arg1: Int, val data: ByteArray)

    private var socket: Socket? = null
    private var input: DataInputStream? = null
    private var output: OutputStream? = null
    private val localId = 1
    private var remoteId = 0
    private var maxPayload = MAX_PAYLOAD
    private val writeAck = Semaphore(0)

    @Volatile
    var isConnected = false
        private set

    /** Called (on the reader thread) when an established connection drops. */
    var onDisconnected: (() -> Unit)? = null

    /**
     * Connects, authenticates and opens a persistent shell stream.
     * [onAuthPrompt] fires when the box is showing its "Allow USB debugging?" dialog.
     */
    fun connect(host: String, port: Int = 5555, authTimeoutMs: Int = 60_000, onAuthPrompt: () -> Unit = {}) {
        close()
        val s = Socket()
        try {
            s.tcpNoDelay = true
            try {
                s.connect(InetSocketAddress(host, port), 3000)
            } catch (e: java.net.SocketTimeoutException) {
                throw java.net.NoRouteToHostException("No answer from $host:$port")
            }
            s.soTimeout = 5000
            socket = s
            input = DataInputStream(s.getInputStream().buffered())
            output = s.getOutputStream()

            send(A_CNXN, A_VERSION, MAX_PAYLOAD, "host::\u0000".toByteArray())

            var sentSignature = false
            var sentPublicKey = false
            while (true) {
                val m = read()
                if (m.cmd == A_CNXN) {
                    if (m.arg1 in 256..(1 shl 20)) maxPayload = minOf(m.arg1, MAX_PAYLOAD)
                    break
                }
                if (m.cmd != A_AUTH || m.arg0 != AUTH_TOKEN) continue
                if (!sentSignature) {
                    send(A_AUTH, AUTH_SIGNATURE, 0, signToken(keyPair, m.data))
                    sentSignature = true
                } else if (!sentPublicKey) {
                    val pub = base64(encodePublicKey(keyPair.public as RSAPublicKey)) + " " + identity + "\u0000"
                    send(A_AUTH, AUTH_RSAPUBLICKEY, 0, pub.toByteArray())
                    sentPublicKey = true
                    s.soTimeout = authTimeoutMs
                    onAuthPrompt()
                } else {
                    throw IOException("Debugging authorization was rejected on the TV")
                }
            }

            s.soTimeout = 5000
            send(A_OPEN, localId, 0, "shell:\u0000".toByteArray())
            while (true) {
                val m = read()
                if (m.cmd == A_OKAY && m.arg1 == localId) {
                    remoteId = m.arg0
                    break
                }
                if (m.cmd == A_CLSE) throw IOException("TV refused to open a shell")
                if (m.cmd == A_WRTE) send(A_OKAY, localId, m.arg0)
            }
            s.soTimeout = 0
            isConnected = true
            Thread({ readLoop() }, "adb-reader").apply { isDaemon = true; start() }
        } catch (e: Exception) {
            close()
            throw e
        }
    }

    /** Runs one command line in the persistent shell (fire-and-forget, flow-controlled). */
    fun exec(commandLine: String) {
        if (!isConnected) throw IOException("Not connected")
        val bytes = (commandLine + "\n").toByteArray()
        var offset = 0
        while (offset < bytes.size) {
            val len = minOf(maxPayload, bytes.size - offset)
            writeAck.drainPermits()
            send(A_WRTE, localId, remoteId, bytes.copyOfRange(offset, offset + len))
            if (!writeAck.tryAcquire(4, TimeUnit.SECONDS)) {
                close()
                throw IOException("TV stopped responding")
            }
            offset += len
        }
    }

    fun close() {
        isConnected = false
        try { socket?.close() } catch (_: Exception) {}
        socket = null
        input = null
        output = null
        writeAck.release()
    }

    private fun readLoop() {
        try {
            while (isConnected) {
                val m = read()
                when (m.cmd) {
                    A_OKAY -> writeAck.release()
                    A_WRTE -> send(A_OKAY, localId, m.arg0)
                    A_CLSE -> throw IOException("Shell closed")
                }
            }
        } catch (_: Exception) {
        }
        val wasConnected = isConnected
        close()
        if (wasConnected) onDisconnected?.invoke()
    }

    private fun send(cmd: Int, arg0: Int, arg1: Int, data: ByteArray = ByteArray(0)) {
        var checksum = 0
        for (b in data) checksum += (b.toInt() and 0xFF)
        val bb = ByteBuffer.allocate(24 + data.size).order(ByteOrder.LITTLE_ENDIAN)
        bb.putInt(cmd).putInt(arg0).putInt(arg1).putInt(data.size).putInt(checksum).putInt(cmd.inv())
        bb.put(data)
        val out = output ?: throw IOException("Not connected")
        synchronized(this) {
            out.write(bb.array())
            out.flush()
        }
    }

    private fun read(): Message {
        val inp = input ?: throw IOException("Not connected")
        val header = ByteArray(24)
        inp.readFully(header)
        val bb = ByteBuffer.wrap(header).order(ByteOrder.LITTLE_ENDIAN)
        val cmd = bb.int
        val arg0 = bb.int
        val arg1 = bb.int
        val len = bb.int
        if (len < 0 || len > (1 shl 20)) throw IOException("Bad ADB packet")
        val data = ByteArray(len)
        if (len > 0) inp.readFully(data)
        return Message(cmd, arg0, arg1, data)
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/lancast/DeviceRemote.kt
package com.example.lancast

import android.content.Context
import android.content.SharedPreferences
import android.os.Handler
import android.os.Looper
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import java.io.File
import java.net.ConnectException
import java.net.InetSocketAddress
import java.net.NoRouteToHostException
import java.net.Socket
import java.net.SocketTimeoutException
import java.security.KeyPair
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/**
 * Direct device remote: drives an Android TV box (e.g. Tanix TX3) over ADB on
 * port 5555, so no companion app is needed on the TV. Every button becomes a
 * real `input keyevent`, so it works in the launcher, settings and any app.
 */
object DeviceRemote {
    const val MODE_VDO = "vdo"
    const val MODE_DEVICE = "device"
    const val ADB_PORT = 5555

    // Android KeyEvent codes
    const val KEY_HOME = 3
    const val KEY_BACK = 4
    const val KEY_DPAD_UP = 19
    const val KEY_DPAD_DOWN = 20
    const val KEY_DPAD_LEFT = 21
    const val KEY_DPAD_RIGHT = 22
    const val KEY_DPAD_CENTER = 23
    const val KEY_VOLUME_UP = 24
    const val KEY_VOLUME_DOWN = 25
    const val KEY_POWER = 26
    const val KEY_SPACE = 62
    const val KEY_ENTER = 66
    const val KEY_DEL = 67
    const val KEY_MENU = 82
    const val KEY_MEDIA_PLAY_PAUSE = 85
    const val KEY_MEDIA_REWIND = 89
    const val KEY_MEDIA_FAST_FORWARD = 90
    const val KEY_MOVE_END = 123
    const val KEY_VOLUME_MUTE = 164

    var mode by mutableStateOf(MODE_VDO)
        private set
    var host by mutableStateOf("")
        private set
    /** disconnected | connecting | auth | connected | error */
    var status by mutableStateOf("disconnected")
        private set
    var message by mutableStateOf("")
        private set
    var scanning by mutableStateOf(false)
        private set
    val found = mutableStateListOf<String>()

    val isDeviceMode: Boolean get() = mode == MODE_DEVICE
    val isConnected: Boolean get() = status == "connected"

    private val executor = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var prefs: SharedPreferences? = null
    private var keyDir: File? = null
    private var keyPair: KeyPair? = null
    @Volatile private var client: AdbClient? = null

    fun init(context: Context) {
        if (prefs != null) return
        val p = context.applicationContext.getSharedPreferences("device_remote", Context.MODE_PRIVATE)
        prefs = p
        keyDir = context.applicationContext.filesDir
        mode = p.getString("mode", MODE_VDO) ?: MODE_VDO
        host = p.getString("host", "") ?: ""
        if (isDeviceMode && host.isNotBlank()) connect(host)
    }

    fun changeMode(newMode: String) {
        mode = newMode
        prefs?.edit()?.putString("mode", newMode)?.apply()
        if (newMode == MODE_DEVICE && host.isNotBlank() && status != "connected" && status != "connecting" && status != "auth") {
            connect(host)
        }
    }

    fun connect(target: String) {
        val h = target.trim()
        if (h.isEmpty()) {
            message = "Enter the TX3's IP address (Settings → Network on the box)"
            return
        }
        host = h
        prefs?.edit()?.putString("host", h)?.apply()
        status = "connecting"
        message = "Connecting to $h…"
        executor.execute { doConnect(h) }
    }

    fun disconnect() {
        executor.execute {
            val c = client
            client = null
            c?.close()
            ui {
                status = "disconnected"
                message = "Disconnected"
            }
        }
    }

    /** Sends one or more Android key codes to the box. */
    fun key(vararg codes: Int) {
        if (codes.isEmpty()) return
        shell("input keyevent " + codes.joinToString(" "))
    }

    /** Types text into whatever field is focused on the box (ASCII only). */
    fun text(value: String, pressEnter: Boolean = false) {
        val clean = value.replace("\n", " ").replace("\r", " ").filter { it.code in 32..126 }
        if (clean.isBlank()) return
        val escaped = clean.replace(" ", "%s").replace("'", "'\\''")
        shell("input text '$escaped'")
        if (pressEnter) key(KEY_ENTER)
    }

    /** Clears the focused text field: jump to end, then backspace. */
    fun clearText() {
        key(KEY_MOVE_END, *IntArray(60) { KEY_DEL })
    }

    fun openSettings() = shell("am start -a android.settings.SETTINGS")

    fun shell(command: String) {
        val target = host
        executor.execute {
            var c = client
            if (c == null || !c.isConnected) {
                if (target.isBlank() || !doConnect(target)) return@execute
                c = client
            }
            try {
                c!!.exec(command)
            } catch (_: Exception) {
                // connection went stale (box slept / Wi-Fi blip): reconnect once and retry
                if (doConnect(target)) {
                    try {
                        client?.exec(command)
                    } catch (e: Exception) {
                        fail("Command failed: ${e.message ?: "unknown error"}")
                    }
                }
            }
        }
    }

    /** Scans the phone's /24 subnet for hosts with ADB port 5555 open. */
    fun scan(phoneIp: String) {
        if (scanning) return
        val prefix = phoneIp.substringBeforeLast('.', "")
        if (prefix.isEmpty() || phoneIp.contains('x')) {
            message = "Connect the phone to the same Wi-Fi as the TX3 first"
            return
        }
        scanning = true
        found.clear()
        message = "Searching $prefix.* for a TV box with network ADB…"
        Thread {
            val pool = Executors.newFixedThreadPool(32)
            val hits = java.util.Collections.synchronizedList(mutableListOf<String>())
            for (i in 1..254) {
                val ip = "$prefix.$i"
                if (ip == phoneIp) continue
                pool.execute {
                    try {
                        Socket().use { it.connect(InetSocketAddress(ip, ADB_PORT), 500) }
                        hits.add(ip)
                        ui { if (ip !in found) found.add(ip) }
                    } catch (_: Exception) {
                    }
                }
            }
            pool.shutdown()
            try { pool.awaitTermination(30, TimeUnit.SECONDS) } catch (_: Exception) {}
            ui {
                scanning = false
                when {
                    hits.isEmpty() -> message = "No box with ADB on port $ADB_PORT found. Enable network/USB debugging on the TX3 (see Setup)."
                    hits.size == 1 && status != "connected" -> connect(hits[0])
                    else -> message = "Found ${hits.size} device(s) — tap one to connect"
                }
            }
        }.start()
    }

    // Runs on the executor thread.
    private fun doConnect(target: String): Boolean {
        val (h, port) = parseTarget(target)
        ui {
            status = "connecting"
            message = "Connecting to $h:$port…"
        }
        try {
            val kp = keyPair ?: AdbClient.loadOrCreateKeyPair(keyDir ?: throw IllegalStateException("Not initialised")).also { keyPair = it }
            client?.close()
            client = null
            val c = AdbClient(kp, "vdo-remote@" + android.os.Build.MODEL.replace(' ', '_'))
            c.onDisconnected = {
                ui {
                    if (client === c || client == null) {
                        status = "disconnected"
                        message = "Connection lost — it will reconnect on the next button press"
                    }
                }
            }
            c.connect(h, port) {
                ui {
                    status = "auth"
                    message = "Look at the TV: tick \"Always allow from this computer\" and press OK with the TX3 remote"
                }
            }
            client = c
            ui {
                status = "connected"
                message = "Controlling $h — every button now goes straight to the box"
            }
            return true
        } catch (e: SocketTimeoutException) {
            fail("No approval received. Accept the \"Allow USB debugging?\" prompt on the TV, then tap Connect again")
        } catch (e: ConnectException) {
            fail("$h refused port $port. Turn on network ADB / USB debugging on the TX3 (see Setup)")
        } catch (e: NoRouteToHostException) {
            fail("Can't reach $h — is the phone on the same Wi-Fi as the TX3?")
        } catch (e: Exception) {
            fail("Couldn't connect to $h: ${e.message ?: e.javaClass.simpleName}")
        }
        return false
    }

    private fun parseTarget(target: String): Pair<String, Int> {
        val t = target.trim()
        val idx = t.lastIndexOf(':')
        if (idx > 0 && t.indexOf(':') == idx) {
            val p = t.substring(idx + 1).toIntOrNull()
            if (p != null && p in 1..65535) return t.substring(0, idx) to p
        }
        return t to ADB_PORT
    }

    private fun fail(msg: String) = ui {
        status = "error"
        message = msg
    }

    private fun ui(block: () -> Unit) {
        if (Looper.myLooper() == Looper.getMainLooper()) block() else main.post(block)
    }
}
EOF

# ==================== 2. TX3 MINI TV RECEIVER MODULE (:tv) ====================
cat << 'EOF' > tv/build.gradle.kts
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.example.lancasttv"
    compileSdk = 34
    defaultConfig {
        applicationId = "com.example.lancasttv"
        minSdk = 21
        targetSdk = 34
        versionCode = 2
        versionName = "2.0"
    }
    signingConfigs {
        create("release") {
            storeFile = rootProject.file("release.keystore")
            storePassword = "vdocast"
            keyAlias = "vdocast"
            keyPassword = "vdocast"
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = signingConfigs.getByName("release")
        }
    }
    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.media3:media3-exoplayer:1.3.1")
    implementation("androidx.media3:media3-ui:1.3.1")
    implementation("androidx.media3:media3-common:1.3.1")
    implementation("org.jellyfin.media3:media3-ffmpeg-decoder:1.3.1+1")
}
EOF

# TV Strings
cat << 'EOF' > tv/src/main/res/values/strings.xml
<resources>
    <string name="app_name">VDO TV</string>
</resources>
EOF

# Modern Professional TV Vector Icons & Leanback Banner
cat << 'EOF' > tv/src/main/res/drawable/ic_launcher_background.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#0F131C"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#181D2A"
        android:pathData="M54,54m-46,0a46,46 0,1 1,92 0a46,46 0,1 1,-92 0" />
</vector>
EOF

cat << 'EOF' > tv/src/main/res/drawable/ic_launcher_foreground.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <!-- Incoming Cast Waves -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M41,24 A15,15 0 0,1 67,24" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M34,18 A23,23 0 0,1 74,18" />

    <!-- Ultra-Slim Smart TV Bezel -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M32,31 h44 c3.9,0 7,3.1 7,7 v26 c0,3.9 -3.1,7 -7,7 h-44 c-3.9,0 -7,-3.1 -7,-7 v-26 c0,-3.9 3.1,-7 7,-7 z" />

    <!-- Inset Cinema Screen -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M32,34 h44 c2.2,0 4,1.8 4,4 v26 c0,2.2 -1.8,4 -4,4 h-44 c-2.2,0 -4,-1.8 -4,-4 v-26 c0,-2.2 1.8,-4 4,-4 z" />

    <!-- Hero Play Beacon -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M49,43.8 c-0.7,-0.4 -1.5,0 -1.5,0.8 v8.8 c0,0.8 0.8,1.2 1.5,0.8 l8,-4.4 c0.7,-0.4 0.7,-1.2 0,-1.6 z" />

    <!-- Cinema Stream Status Bar -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="1.8"
        android:strokeLineCap="round"
        android:pathData="M36,62 h16" />
    <path
        android:strokeColor="#1E293B"
        android:strokeWidth="1.8"
        android:strokeLineCap="round"
        android:pathData="M54,62 h18" />

    <!-- Minimalist TV Stand -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M51.5,71 h5 v5 h-5 z" />
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M40.3,76 h27.4 c0.7,0 1.3,0.6 1.3,1.3 c0,0.7 -0.6,1.3 -1.3,1.3 h-27.4 c-0.7,0 -1.3,-0.6 -1.3,-1.3 c0,-0.7 0.6,-1.3 1.3,-1.3 z" />
</vector>
EOF

cat << 'EOF' > tv/src/main/res/drawable/ic_launcher.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#0F131C"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#181D2A"
        android:pathData="M54,54m-46,0a46,46 0,1 1,92 0a46,46 0,1 1,-92 0" />

    <!-- Incoming Cast Waves -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3"
        android:strokeLineCap="round"
        android:pathData="M41,24 A15,15 0 0,1 67,24" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.5"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M34,18 A23,23 0 0,1 74,18" />

    <!-- Ultra-Slim Smart TV Bezel -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M32,31 h44 c3.9,0 7,3.1 7,7 v26 c0,3.9 -3.1,7 -7,7 h-44 c-3.9,0 -7,-3.1 -7,-7 v-26 c0,-3.9 3.1,-7 7,-7 z" />

    <!-- Inset Cinema Screen -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M32,34 h44 c2.2,0 4,1.8 4,4 v26 c0,2.2 -1.8,4 -4,4 h-44 c-2.2,0 -4,-1.8 -4,-4 v-26 c0,-2.2 1.8,-4 4,-4 z" />

    <!-- Hero Play Beacon -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M49,43.8 c-0.7,-0.4 -1.5,0 -1.5,0.8 v8.8 c0,0.8 0.8,1.2 1.5,0.8 l8,-4.4 c0.7,-0.4 0.7,-1.2 0,-1.6 z" />

    <!-- Cinema Stream Status Bar -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="1.8"
        android:strokeLineCap="round"
        android:pathData="M36,62 h16" />
    <path
        android:strokeColor="#1E293B"
        android:strokeWidth="1.8"
        android:strokeLineCap="round"
        android:pathData="M54,62 h18" />

    <!-- Minimalist TV Stand -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M51.5,71 h5 v5 h-5 z" />
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M40.3,76 h27.4 c0.7,0 1.3,0.6 1.3,1.3 c0,0.7 -0.6,1.3 -1.3,1.3 h-27.4 c-0.7,0 -1.3,-0.6 -1.3,-1.3 c0,-0.7 0.6,-1.3 1.3,-1.3 z" />
</vector>
EOF

# Premium Widescreen 16:9 Leanback TV Launcher Banner for VDO TV (320x180 dp)
cat << 'EOF' > tv/src/main/res/drawable/tv_banner.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="320dp"
    android:height="180dp"
    android:viewportWidth="320"
    android:viewportHeight="180">
    <!-- Clean Dark Base -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M0,0h320v180h-320z" />
    <path
        android:strokeColor="#1E293B"
        android:strokeWidth="1.5"
        android:pathData="M1,1 h318 v178 h-318 z" />

    <!-- LEFT: TV Display Artwork -->
    <!-- Incoming Cast Waves -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="3.5"
        android:strokeLineCap="round"
        android:pathData="M62,44 A20,20 0 0,1 98,44" />
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.8"
        android:strokeAlpha="0.6"
        android:strokeLineCap="round"
        android:pathData="M52,35 A30,30 0 0,1 108,35" />

    <!-- TV Chassis -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M43,54 h74 c5,0 9,4 9,9 v46 c0,5 -4,9 -9,9 h-74 c-5,0 -9,-4 -9,-9 v-46 c0,-5 4,-9 9,-9 z" />

    <!-- OLED Cinema Screen -->
    <path
        android:fillColor="#0F131C"
        android:pathData="M44,58 h72 c3.3,0 6,2.7 6,6 v44 c0,3.3 -2.7,6 -6,6 h-72 c-3.3,0 -6,-2.7 -6,-6 v-44 c0,-3.3 2.7,-6 6,-6 z" />

    <!-- Radiant Hero Play Beacon -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M74,76.5 c-0.9,-0.5 -2,0.1 -2,1.2 v14.6 c0,1.1 1.1,1.7 2,1.2 l14,-7.3 c0.9,-0.5 0.9,-1.9 0,-2.4 z" />

    <!-- Cinema Stream Status Bar -->
    <path
        android:strokeColor="#8AB4F8"
        android:strokeWidth="2.2"
        android:strokeLineCap="round"
        android:pathData="M50,104 h28" />
    <path
        android:strokeColor="#1E293B"
        android:strokeWidth="2.2"
        android:strokeLineCap="round"
        android:pathData="M82,104 h28" />

    <!-- TV Stand -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M76,118 h8 v8 h-8 z" />
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M58,126 h44 c1.1,0 2,0.9 2,2 c0,1.1 -0.9,2 -2,2 h-44 c-1.1,0 -2,-0.9 -2,-2 c0,-1.1 0.9,-2 2,-2 z" />

    <!-- RIGHT: Typography & Branding -->
    <!-- 'V' -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M148,60 L162,106 L174,106 L188,60 L176,60 L168,90 L160,60 Z" />

    <!-- 'D' -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M196,60 H215 C224.5,60 231,67.5 231,77 V89 C231,98.5 224.5,106 215,106 H196 Z M207,71 V95 H214 C218,95 220,92.5 220,88 V78 C220,73.5 218,71 214,71 Z" />

    <!-- 'O' -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M255,60 C244.5,60 238,68 238,78 V88 C238,98 244.5,106 255,106 C265.5,106 272,98 272,88 V78 C272,68 265.5,60 255,60 Z M255,71 C259.5,71 261.5,74 261.5,79 V87 C261.5,92 259.5,95 255,95 C250.5,95 248.5,92 248.5,87 V79 C248.5,74 250.5,71 255,71 Z" />

    <!-- 'TV' Pill Badge -->
    <path
        android:fillColor="#0F131C"
        android:strokeColor="#8AB4F8"
        android:strokeWidth="1.5"
        android:pathData="M284,66 h21 c2.8,0 5,2.2 5,5 v11 c0,2.8 -2.2,5 -5,5 h-21 c-2.8,0 -5,-2.2 -5,-5 v-11 c0,-2.8 2.2,-5 5,-5 z" />

    <!-- 'TV' Letters -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M287,71.5 h7 v2 h-2.4 v7.5 h-2.2 v-7.5 h-2.4 z" />
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M296,71.5 h2.2 l1.9,6.5 l1.9,-6.5 h2.2 l-3.1,9.5 h-2 z" />

    <!-- Accent Divider Bar -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M148,117 h162 v2.5 h-162 z" />

    <!-- Status Indicator Dot -->
    <path
        android:fillColor="#8AB4F8"
        android:pathData="M152,147 m-2.5,0 a2.5,2.5 0,1,0 5,0 a2.5,2.5 0,1,0 -5,0" />
</vector>
EOF

cat << 'EOF' > tv/src/main/res/mipmap-anydpi-v26/ic_launcher.xml
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
EOF

cat << 'EOF' > tv/src/main/AndroidManifest.xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
    <uses-permission android:name="android.permission.CHANGE_WIFI_MULTICAST_STATE" />
    <uses-permission android:name="android.permission.WAKE_LOCK" />

    <uses-feature android:name="android.software.leanback" android:required="false" />
    <uses-feature android:name="android.hardware.touchscreen" android:required="false" />

    <application
        android:label="@string/app_name"
        android:icon="@mipmap/ic_launcher"
        android:banner="@drawable/tv_banner"
        android:usesCleartextTraffic="true"
        android:theme="@android:style/Theme.Black.NoTitleBar.Fullscreen">
        <activity
            android:name=".TvReceiverActivity"
            android:exported="true"
            android:configChanges="orientation|screenSize|screenLayout|keyboardHidden">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
                <category android:name="android.intent.category.LEANBACK_LAUNCHER" />
            </intent-filter>
        </activity>

        <!-- VDO Remote Keyboard Input Method Service for TX3 Mini & Android TV -->
        <service
            android:name=".VdoRemoteImeService"
            android:label="VDO Remote Keyboard"
            android:permission="android.permission.BIND_INPUT_METHOD"
            android:exported="true">
            <intent-filter>
                <action android:name="android.view.InputMethod" />
            </intent-filter>
            <meta-data
                android:name="android.view.im"
                android:resource="@xml/method" />
        </service>
    </application>
</manifest>
EOF

cat << 'EOF' > tv/src/main/res/xml/method.xml
<?xml version="1.0" encoding="utf-8"?>
<input-method xmlns:android="http://schemas.android.com/apk/res/android"
    android:settingsActivity="com.example.lancasttv.TvReceiverActivity" />
EOF

cat << 'EOF' > tv/src/main/java/com/example/lancasttv/TvReceiverActivity.kt
@file:OptIn(androidx.media3.common.util.UnstableApi::class)
package com.example.lancasttv

import android.annotation.SuppressLint
import android.app.Activity
import android.app.AlertDialog
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioManager
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.PlaybackParameters
import androidx.media3.common.C
import androidx.media3.common.Player
import androidx.media3.common.TrackSelectionOverride
import androidx.media3.common.Tracks
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.DefaultRenderersFactory
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.Renderer
import androidx.media3.exoplayer.audio.AudioRendererEventListener
import androidx.media3.exoplayer.audio.AudioSink
import androidx.media3.exoplayer.audio.DefaultAudioSink
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector
import androidx.media3.exoplayer.video.VideoRendererEventListener
import androidx.media3.ui.AspectRatioFrameLayout
import androidx.media3.ui.PlayerView
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.ArrayList
import java.util.Date
import java.util.Locale

class SafeRenderersFactory(context: Context) : DefaultRenderersFactory(context) {
    init {
        setEnableDecoderFallback(true)
    }

    // Always output decoded PCM. Many TV boxes (e.g. Amlogic TX3) report Dolby/DTS
    // passthrough support over HDMI, but the TV/receiver plays silence. A sink built
    // without a Context only advertises PCM, so ExoPlayer never tries passthrough.
    @Suppress("DEPRECATION")
    override fun buildAudioSink(
        context: Context,
        enableFloatOutput: Boolean,
        enableAudioTrackPlaybackParams: Boolean
    ): AudioSink {
        return DefaultAudioSink.Builder()
            .setEnableFloatOutput(enableFloatOutput)
            .setEnableAudioTrackPlaybackParams(enableAudioTrackPlaybackParams)
            .build()
    }

    // Hide the box's own Dolby/DTS MediaCodec decoders (often unlicensed stubs that
    // decode to silence) so those tracks go to the FFmpeg software decoder instead.
    private fun isDolbyOrDts(mime: String): Boolean {
        val m = mime.lowercase(Locale.US)
        return m.startsWith("audio/ac3") || m.startsWith("audio/eac3") || m.startsWith("audio/ac4") ||
            m.startsWith("audio/true-hd") || m.startsWith("audio/vnd.dts") || m.startsWith("audio/mhm1")
    }

    override fun buildVideoRenderers(
        context: Context,
        extensionRendererMode: Int,
        mediaCodecSelector: MediaCodecSelector,
        enableDecoderFallback: Boolean,
        eventHandler: Handler,
        eventListener: VideoRendererEventListener,
        allowedVideoJoiningTimeMs: Long,
        out: ArrayList<Renderer>
    ) {
        // Always use hardware MediaCodec video decoders.
        // Never load ExperimentalFfmpegVideoRenderer to avoid native crashes on movies.
        super.buildVideoRenderers(
            context,
            EXTENSION_RENDERER_MODE_OFF,
            mediaCodecSelector,
            enableDecoderFallback,
            eventHandler,
            eventListener,
            allowedVideoJoiningTimeMs,
            out
        )
    }

    override fun buildAudioRenderers(
        context: Context,
        extensionRendererMode: Int,
        mediaCodecSelector: MediaCodecSelector,
        enableDecoderFallback: Boolean,
        audioSink: AudioSink,
        eventHandler: Handler,
        eventListener: AudioRendererEventListener,
        out: ArrayList<Renderer>
    ) {
        // 1. Hardware MediaCodec audio renderers (AAC, MP3, Opus...), Dolby/DTS excluded
        val filteredSelector = MediaCodecSelector { mime, secure, tunneling ->
            if (isDolbyOrDts(mime)) emptyList()
            else mediaCodecSelector.getDecoderInfos(mime, secure, tunneling)
        }
        super.buildAudioRenderers(
            context,
            EXTENSION_RENDERER_MODE_OFF,
            filteredSelector,
            enableDecoderFallback,
            audioSink,
            eventHandler,
            eventListener,
            out
        )

        // 2. FFmpeg audio renderer fallback for software decoding of AC3 / E-AC3 / DTS
        try {
            val clazz = Class.forName("androidx.media3.decoder.ffmpeg.FfmpegAudioRenderer")
            val constructor = clazz.getConstructor(
                Handler::class.java,
                AudioRendererEventListener::class.java,
                AudioSink::class.java
            )
            val renderer = constructor.newInstance(eventHandler, eventListener, audioSink) as Renderer
            out.add(renderer)
            Log.i("VdoTv", "FFmpeg audio renderer successfully loaded for AC3/DTS software fallback")
        } catch (e: Throwable) {
            Log.w("VdoTv", "FFmpeg audio renderer not available: ${e.message}")
        }
    }
}

class TvReceiverActivity : Activity() {

    private lateinit var nsdManager: NsdManager
    private var discoveryListener: NsdManager.DiscoveryListener? = null
    private var exoPlayer: ExoPlayer? = null
    private lateinit var playerView: PlayerView

    private lateinit var ambientContainer: LinearLayout
    private lateinit var clockView: TextView
    private lateinit var dateView: TextView
    private lateinit var statusText: TextView

    private lateinit var osdContainer: LinearLayout
    private lateinit var osdTitle: TextView
    private lateinit var osdTime: TextView
    private lateinit var osdProgressBar: ProgressBar

    private lateinit var hudToast: TextView

    private val mainHandler = Handler(Looper.getMainLooper())
    private var isPolling = false
    private var connected = false
    private var phoneHost: String? = null
    private var phonePort = 5050
    private var lastSeq = 0

    private var currentTitle = "Video"
    private var currentVolume = 1.0f
    private var isMuted = false
    private var currentSpeed = 1.0f
    private var currentAspect = "contain"

    // Thread-safe telemetry states updated on UI thread and read by reporting thread
    @Volatile private var isPlayerActive = false
    @Volatile private var isPlaybackPlaying = false
    @Volatile private var playerPlaybackState = Player.STATE_IDLE
    @Volatile private var currentPlaybackPosition = 0L
    @Volatile private var currentPlaybackDuration = 0L

    private val clockRunnable = object : Runnable {
        override fun run() {
            updateClock()
            mainHandler.postDelayed(this, 1000)
        }
    }

    private val osdHideRunnable = Runnable {
        osdContainer.visibility = View.GONE
    }

    private val hudHideRunnable = Runnable {
        hudToast.visibility = View.GONE
    }

    @SuppressLint("SetTextI18n")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        Thread.setDefaultUncaughtExceptionHandler { thread, throwable ->
            Log.e("VdoTv", "Uncaught exception on thread ${thread.name}", throwable)
        }

        // Route hardware volume keys to media stream and request audio focus
        volumeControlStream = AudioManager.STREAM_MUSIC
        requestMediaAudioFocus()

        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)

        @Suppress("DEPRECATION")
        window.decorView.systemUiVisibility = (
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE
            or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
            or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            or View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
            or View.SYSTEM_UI_FLAG_FULLSCREEN
            or View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
        )

        val root = FrameLayout(this).apply { setBackgroundColor(Color.BLACK) }

        // 1. Native ExoPlayer View with safe hardware video & FFmpeg audio decoders
        playerView = PlayerView(this).apply {
            layoutParams = FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
            useController = false
            setBackgroundColor(Color.BLACK)
            visibility = View.GONE
        }
        root.addView(playerView)

        val renderersFactory = SafeRenderersFactory(this)
        exoPlayer = ExoPlayer.Builder(this, renderersFactory).build().apply {
            addListener(object : Player.Listener {
                override fun onPlaybackStateChanged(playbackState: Int) {
                    playerPlaybackState = playbackState
                    if (playbackState == Player.STATE_ENDED) {
                        showHud("⏹", "Playback Ended")
                    }
                    updateOsdProgress()
                }

                override fun onIsPlayingChanged(isPlaying: Boolean) {
                    isPlaybackPlaying = isPlaying
                    updateOsdProgress()
                }

                override fun onTracksChanged(tracks: Tracks) {
                    val p = exoPlayer ?: return
                    val audio = trackChoices(p, C.TRACK_TYPE_AUDIO)
                    if (audio.isEmpty()) {
                        if (tracks.groups.any { it.type == C.TRACK_TYPE_AUDIO }) {
                            showHud("🔇", "Audio format not supported on this TV")
                        }
                        return
                    }
                    if (selectedIndex(audio) < 0) {
                        if (autoFixedAudio) return
                        autoFixedAudio = true
                        applyTrack(p, C.TRACK_TYPE_AUDIO, audio[0])
                    } else if (audio.size > 1 && !announcedTracks) {
                        announcedTracks = true
                        showHud("🔊", "Audio: ${audio[selectedIndex(audio)].label} (${audio.size} tracks, Menu to change)")
                    }
                }

                override fun onPlayerError(error: PlaybackException) {
                    Log.e("VdoTv", "ExoPlayer playback error: ${error.errorCodeName}", error)
                    showHud("⚠️", error.localizedMessage ?: "Playback Error")
                }
            })
        }
        playerView.player = exoPlayer

        // 2. Ambient Standby Container
        ambientContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundColor(Color.parseColor("#0F131C"))
            layoutParams = FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
        }

        val brandLogo = TextView(this).apply {
            text = "VDO TV"
            setTextColor(Color.parseColor("#8AB4F8"))
            textSize = 34f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 10)
        }
        ambientContainer.addView(brandLogo)

        clockView = TextView(this).apply {
            text = "--:--"
            setTextColor(Color.WHITE)
            textSize = 64f
            typeface = Typeface.create("sans-serif-thin", Typeface.NORMAL)
            gravity = Gravity.CENTER
        }
        ambientContainer.addView(clockView)

        dateView = TextView(this).apply {
            text = "Ready to Cast"
            setTextColor(Color.parseColor("#94A3B8"))
            textSize = 18f
            gravity = Gravity.CENTER
            setPadding(0, 4, 0, 24)
        }
        ambientContainer.addView(dateView)

        statusText = TextView(this).apply {
            text = "Searching for VDO Remote on Wi-Fi...\nMake sure your phone and TV box are on the same Wi-Fi network."
            setTextColor(Color.parseColor("#8AB4F8"))
            textSize = 16f
            gravity = Gravity.CENTER
            setPadding(40, 16, 40, 16)
        }
        ambientContainer.addView(statusText)
        root.addView(ambientContainer)

        // 3. Cinematic OSD Overlay
        osdContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM).apply {
                setMargins(40, 0, 40, 30)
            }
            background = GradientDrawable().apply {
                setColor(Color.parseColor("#E6141926"))
                cornerRadius = 24f
            }
            setPadding(30, 20, 30, 20)
            visibility = View.GONE
        }

        osdTitle = TextView(this).apply {
            text = "Playing Video"
            setTextColor(Color.WHITE)
            textSize = 20f
            typeface = Typeface.DEFAULT_BOLD
        }
        osdContainer.addView(osdTitle)

        osdProgressBar = ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal).apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 12).apply {
                setMargins(0, 10, 0, 8)
            }
            max = 1000
            progressDrawable = GradientDrawable().apply {
                setColor(Color.parseColor("#8AB4F8"))
                cornerRadius = 6f
            }
        }
        osdContainer.addView(osdProgressBar)

        osdTime = TextView(this).apply {
            text = "00:00 / 00:00"
            setTextColor(Color.parseColor("#94A3B8"))
            textSize = 14f
        }
        osdContainer.addView(osdTime)
        root.addView(osdContainer)

        // 4. Center HUD Toast
        hudToast = TextView(this).apply {
            layoutParams = FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER)
            background = GradientDrawable().apply {
                setColor(Color.parseColor("#F0141926"))
                cornerRadius = 28f
                setStroke(2, Color.parseColor("#283248"))
            }
            setPadding(40, 16, 40, 16)
            setTextColor(Color.WHITE)
            textSize = 22f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            visibility = View.GONE
        }
        root.addView(hudToast)

        setContentView(root)

        mainHandler.post(clockRunnable)

        nsdManager = getSystemService(Context.NSD_SERVICE) as NsdManager
        startDiscovery()
    }

    private fun requestMediaAudioFocus() {
        val audioManager = getSystemService(Context.AUDIO_SERVICE) as? AudioManager
        @Suppress("DEPRECATION")
        audioManager?.requestAudioFocus(null, AudioManager.STREAM_MUSIC, AudioManager.AUDIOFOCUS_GAIN)
    }

    override fun onResume() {
        super.onResume()
        requestMediaAudioFocus()
    }

    private fun updateClock() {
        val now = Date()
        clockView.text = SimpleDateFormat("HH:mm", Locale.getDefault()).format(now)
        dateView.text = SimpleDateFormat("EEEE, MMMM d", Locale.getDefault()).format(now)
        updateOsdProgress()
    }

    private fun updateOsdProgress() {
        val player = exoPlayer ?: return
        isPlaybackPlaying = player.isPlaying
        playerPlaybackState = player.playbackState
        currentPlaybackPosition = player.currentPosition
        currentPlaybackDuration = player.duration

        if (playerView.visibility == View.VISIBLE && player.duration > 0) {
            val progress = ((player.currentPosition.toDouble() / player.duration) * 1000).toInt()
            osdProgressBar.progress = progress
            osdTime.text = "${formatTime(player.currentPosition)} / ${formatTime(player.duration)}"
        }
    }

    private fun showOsd() {
        osdContainer.visibility = View.VISIBLE
        updateOsdProgress()
        mainHandler.removeCallbacks(osdHideRunnable)
        mainHandler.postDelayed(osdHideRunnable, 3000)
    }

    private fun showHud(icon: String, text: String) {
        hudToast.text = "$icon  $text"
        hudToast.visibility = View.VISIBLE
        mainHandler.removeCallbacks(hudHideRunnable)
        mainHandler.postDelayed(hudHideRunnable, 1500)
        showOsd()
    }

    private fun formatTime(ms: Long): String {
        if (ms <= 0) return "00:00"
        val totalSec = ms / 1000
        val m = totalSec / 60
        val s = totalSec % 60
        return String.format(Locale.US, "%02d:%02d", m, s)
    }

    private fun formatHost(host: String): String {
        return if (host.contains(":") && !host.startsWith("[")) "[$host]" else host
    }

    private fun startDiscovery() {
        discoveryListener = object : NsdManager.DiscoveryListener {
            override fun onDiscoveryStarted(regType: String) {}
            override fun onServiceFound(service: NsdServiceInfo) {
                val isTarget = service.serviceType.contains("_vdocast") || service.serviceType.contains("_lancast")
                if (isTarget && !connected) {
                    nsdManager.resolveService(service, object : NsdManager.ResolveListener {
                        override fun onResolveFailed(info: NsdServiceInfo, errorCode: Int) {}
                        override fun onServiceResolved(info: NsdServiceInfo) {
                            val host = info.host?.hostAddress ?: return
                            phoneHost = host
                            phonePort = info.port
                            connected = true
                            runOnUiThread {
                                statusText.text = "Connected to VDO Remote on Wi-Fi\nReady to Cast"
                                statusText.setTextColor(Color.parseColor("#34D399"))
                            }
                            startStatePolling()
                        }
                    })
                }
            }
            override fun onServiceLost(service: NsdServiceInfo) {
                connected = false
                runOnUiThread {
                    statusText.text = "Searching for VDO Remote on Wi-Fi...\nMake sure your phone and TV box are on the same Wi-Fi network."
                    statusText.setTextColor(Color.parseColor("#8AB4F8"))
                }
            }
            override fun onDiscoveryStopped(serviceType: String) {}
            override fun onStartDiscoveryFailed(serviceType: String, errorCode: Int) {}
            override fun onStopDiscoveryFailed(serviceType: String, errorCode: Int) {}
        }
        try {
            nsdManager.discoverServices("_vdocast._tcp.", NsdManager.PROTOCOL_DNS_SD, discoveryListener)
        } catch (_: Exception) {}
    }

    private fun startStatePolling() {
        if (isPolling) return
        isPolling = true

        // Command Polling Thread
        Thread {
            while (isPolling) {
                val host = phoneHost
                if (host != null) {
                    try {
                        val url = URL("http://${formatHost(host)}:$phonePort/api/state")
                        val conn = (url.openConnection() as HttpURLConnection).apply {
                            connectTimeout = 1000
                            readTimeout = 1000
                        }
                        if (conn.responseCode == 200) {
                            val reader = BufferedReader(InputStreamReader(conn.inputStream))
                            val resp = reader.readText()
                            reader.close()
                            val json = JSONObject(resp)
                            val seq = json.optInt("seq", 0)
                            if (seq != lastSeq) {
                                lastSeq = seq
                                val cmd = json.optString("cmd", "")
                                val value = json.optDouble("val", 0.0)
                                val strVal = json.optString("strVal", "")
                                mainHandler.post { executeRemoteCommand(cmd, value, strVal) }
                            }
                        }
                        conn.disconnect()
                    } catch (_: Exception) {}
                }
                try { Thread.sleep(200) } catch (_: Exception) {}
            }
        }.start()

        // Telemetry Reporting Thread (every 500ms) - only reads volatile variables
        Thread {
            while (isPolling) {
                reportStatusToPhone()
                try { Thread.sleep(500) } catch (_: Exception) {}
            }
        }.start()
    }

    private fun executeRemoteCommand(cmd: String, value: Double, strVal: String) {
        val player = exoPlayer ?: return
        try {
            when (cmd) {
                "load" -> {
                    currentTitle = if (strVal.isNotEmpty()) strVal else "Playing Video"
                    osdTitle.text = currentTitle
                    ambientContainer.visibility = View.GONE
                    playerView.visibility = View.VISIBLE
                    isPlayerActive = true

                    val host = phoneHost ?: return
                    val streamUrl = "http://${formatHost(host)}:$phonePort/stream?t=$lastSeq"
                    val mediaItem = MediaItem.fromUri(streamUrl)
                    announcedTracks = false
                    autoFixedAudio = false
                    player.setMediaItem(mediaItem)
                    player.prepare()
                    player.play()
                    showHud("▶", "Playing")
                }
                "play" -> {
                    resumePlayback(player)
                    showHud("▶", "Play")
                }
                "pause" -> {
                    player.pause()
                    showHud("⏸", "Paused")
                }
                "toggle" -> {
                    // Use playWhenReady (the user's intent), not isPlaying: isPlaying is false
                    // while buffering or after a stream error, which made resume a no-op.
                    if (player.playWhenReady && player.playbackState != Player.STATE_IDLE && player.playbackState != Player.STATE_ENDED) {
                        player.pause()
                        showHud("⏸", "Paused")
                    } else {
                        resumePlayback(player)
                        showHud("▶", "Play")
                    }
                }
                "cycleAudio" -> cycleTrack(player, C.TRACK_TYPE_AUDIO)
                "cycleSubtitle" -> cycleTrack(player, C.TRACK_TYPE_TEXT)
                "tracks" -> showTrackMenu()
                "seekRelative" -> {
                    val newPos = maxOf(0L, minOf(player.duration, player.currentPosition + (value * 1000).toLong()))
                    player.seekTo(newPos)
                    val sign = if (value >= 0) "+" else ""
                    showHud(if (value >= 0) "⏩" else "⏪", "$sign${value.toInt()}s (${formatTime(newPos)})")
                }
                "seekAbsolute" -> {
                    val newPos = (value * 1000).toLong()
                    player.seekTo(newPos)
                    showHud("⏩", formatTime(newPos))
                }
                "setVolume" -> {
                    currentVolume = value.toFloat().coerceIn(0f, 1f)
                    isMuted = false
                    player.volume = currentVolume
                    showHud("🔊", "${(currentVolume * 100).toInt()}%")
                }
                "volumeRelative" -> {
                    currentVolume = (currentVolume + value.toFloat()).coerceIn(0f, 1f)
                    isMuted = false
                    player.volume = currentVolume
                    showHud("🔊", "${(currentVolume * 100).toInt()}%")
                }
                "mute" -> {
                    isMuted = !isMuted
                    player.volume = if (isMuted) 0f else currentVolume
                    showHud(if (isMuted) "🔇" else "🔊", if (isMuted) "Muted" else "${(currentVolume * 100).toInt()}%")
                }
                "setSpeed" -> {
                    currentSpeed = value.toFloat().coerceAtLeast(0.25f)
                    player.playbackParameters = PlaybackParameters(currentSpeed)
                    showHud("⚡", "${currentSpeed}x Speed")
                }
                "setAspect" -> {
                    currentAspect = strVal
                    playerView.resizeMode = when (strVal) {
                        "cover" -> AspectRatioFrameLayout.RESIZE_MODE_ZOOM
                        "fill" -> AspectRatioFrameLayout.RESIZE_MODE_FILL
                        else -> AspectRatioFrameLayout.RESIZE_MODE_FIT
                    }
                    val label = when (strVal) {
                        "cover" -> "Fill"
                        "fill" -> "Stretch"
                        else -> "Fit"
                    }
                    showHud("🔲", "Aspect: $label")
                }
                "home" -> {
                    showHud("🏠", "Home")
                    try {
                        val homeIntent = Intent(Intent.ACTION_MAIN).apply {
                            addCategory(Intent.CATEGORY_HOME)
                            flags = Intent.FLAG_ACTIVITY_NEW_TASK
                        }
                        startActivity(homeIntent)
                    } catch (e: Exception) {
                        Log.e("VdoTv", "Error launching Home: ${e.message}")
                    }
                }
                "back" -> {
                    if (isPlayerActive) {
                        isPlayerActive = false
                        player.stop()
                        playerView.visibility = View.GONE
                        ambientContainer.visibility = View.VISIBLE
                        showHud("↩", "Back to Standby")
                    } else {
                        showHud("↩", "Back")
                        try {
                            onBackPressed()
                        } catch (_: Exception) {
                            moveTaskToBack(true)
                        }
                    }
                }
                "stop" -> {
                    isPlayerActive = false
                    player.stop()
                    playerView.visibility = View.GONE
                    ambientContainer.visibility = View.VISIBLE
                    showHud("⏹", "Standby")
                }
                "menu" -> {
                    if (osdContainer.visibility == View.VISIBLE) {
                        osdContainer.visibility = View.GONE
                    } else {
                        showOsd()
                    }
                }
                "type", "typeAndEnter" -> {
                    if (strVal.startsWith("http://") || strVal.startsWith("https://")) {
                        showHud("🔗", "Opening URL")
                        currentTitle = strVal
                        osdTitle.text = currentTitle
                        ambientContainer.visibility = View.GONE
                        playerView.visibility = View.VISIBLE
                        isPlayerActive = true
                        player.setMediaItem(MediaItem.fromUri(strVal))
                        player.prepare()
                        player.play()
                    } else {
                        val disp = if (strVal.length > 25) strVal.take(22) + "..." else strVal
                        showHud("🎙️", "\"${disp}\"")
                    }
                }
            }
        } catch (e: Throwable) {
            Log.e("VdoTv", "Error in executeRemoteCommand($cmd): ${e.message}", e)
            showHud("⚠️", e.message ?: "Playback Error")
        }
    }

    // Resume even if the player dropped to IDLE (e.g. the phone's stream connection
    // timed out during a long pause) or reached the end.
    private fun resumePlayback(player: ExoPlayer) {
        if (!isPlayerActive) return
        when (player.playbackState) {
            Player.STATE_IDLE -> {
                val pos = player.currentPosition
                player.prepare()
                if (pos > 0) player.seekTo(pos)
            }
            Player.STATE_ENDED -> player.seekTo(0)
        }
        player.play()
    }

    private data class TrackChoice(val group: Tracks.Group, val index: Int, val label: String)

    private fun trackChoices(player: ExoPlayer, type: Int): List<TrackChoice> {
        val out = mutableListOf<TrackChoice>()
        for (group in player.currentTracks.groups) {
            if (group.type != type) continue
            for (i in 0 until group.length) {
                if (!group.isTrackSupported(i)) continue
                val f = group.getTrackFormat(i)
                val parts = mutableListOf<String>()
                f.label?.takeIf { it.isNotBlank() }?.let { parts.add(it) }
                f.language?.takeIf { it.isNotBlank() && it != "und" }?.let {
                    val name = Locale(it).displayLanguage
                    if (parts.none { p -> p.equals(name, true) }) parts.add(name)
                }
                if (type == C.TRACK_TYPE_AUDIO) {
                    val mime = f.sampleMimeType ?: ""
                    when {
                        mime.startsWith("audio/eac3") -> parts.add("Dolby Digital+")
                        mime.startsWith("audio/ac3") -> parts.add("Dolby Digital")
                        mime.startsWith("audio/true-hd") -> parts.add("TrueHD")
                        mime.startsWith("audio/vnd.dts") -> parts.add("DTS")
                        mime.startsWith("audio/mp4a") -> parts.add("AAC")
                    }
                }
                if (type == C.TRACK_TYPE_AUDIO && f.channelCount > 0) {
                    parts.add(when (f.channelCount) { 1 -> "Mono"; 2 -> "Stereo"; 6 -> "5.1"; 8 -> "7.1"; else -> "${f.channelCount}ch" })
                }
                val label = if (parts.isEmpty()) "Track ${out.size + 1}" else parts.joinToString(" · ")
                out.add(TrackChoice(group, i, label))
            }
        }
        return out
    }

    private fun selectedIndex(choices: List<TrackChoice>): Int =
        choices.indexOfFirst { it.group.isTrackSelected(it.index) }

    private fun applyTrack(player: ExoPlayer, type: Int, choice: TrackChoice?) {
        val b = player.trackSelectionParameters.buildUpon()
        if (choice == null) {
            b.clearOverridesOfType(type).setTrackTypeDisabled(type, true)
        } else {
            b.setTrackTypeDisabled(type, false)
                .setOverrideForType(TrackSelectionOverride(choice.group.mediaTrackGroup, choice.index))
        }
        player.trackSelectionParameters = b.build()
    }

    private fun cycleTrack(player: ExoPlayer, type: Int) {
        val choices = trackChoices(player, type)
        val isText = type == C.TRACK_TYPE_TEXT
        val icon = if (isText) "💬" else "🔊"
        if (choices.isEmpty()) {
            showHud(icon, if (isText) "No subtitles in this video" else "No audio tracks")
            return
        }
        val textOff = isText && player.trackSelectionParameters.disabledTrackTypes.contains(C.TRACK_TYPE_TEXT)
        val cur = if (textOff) -1 else selectedIndex(choices)
        if (isText) {
            // Off -> track 1 -> track 2 -> ... -> Off
            val next = cur + 1
            if (next >= choices.size) {
                applyTrack(player, type, null)
                showHud(icon, "Subtitles Off")
            } else {
                applyTrack(player, type, choices[next])
                showHud(icon, choices[next].label)
            }
        } else {
            if (choices.size == 1) {
                showHud(icon, "Only one audio track: ${choices[0].label}")
                return
            }
            val next = (cur + 1) % choices.size
            applyTrack(player, type, choices[next])
            showHud(icon, "Audio: ${choices[next].label}")
        }
    }

    private var trackDialog: AlertDialog? = null
    private var announcedTracks = false
    private var autoFixedAudio = false

    private fun showTrackMenu() {
        val player = exoPlayer ?: return
        if (!isPlayerActive) return
        trackDialog?.dismiss()
        val audio = trackChoices(player, C.TRACK_TYPE_AUDIO)
        val subs = trackChoices(player, C.TRACK_TYPE_TEXT)
        val items = mutableListOf<String>()
        val actions = mutableListOf<() -> Unit>()
        val curAudio = selectedIndex(audio)
        audio.forEachIndexed { i, c ->
            items.add((if (i == curAudio) "● " else "○ ") + "Audio: " + c.label)
            actions.add { applyTrack(player, C.TRACK_TYPE_AUDIO, c); showHud("🔊", "Audio: ${c.label}") }
        }
        val textOff = player.trackSelectionParameters.disabledTrackTypes.contains(C.TRACK_TYPE_TEXT)
        val curSub = if (textOff) -1 else selectedIndex(subs)
        items.add((if (curSub < 0) "● " else "○ ") + "Subtitles: Off")
        actions.add { applyTrack(player, C.TRACK_TYPE_TEXT, null); showHud("💬", "Subtitles Off") }
        subs.forEachIndexed { i, c ->
            items.add((if (i == curSub) "● " else "○ ") + "Subtitles: " + c.label)
            actions.add { applyTrack(player, C.TRACK_TYPE_TEXT, c); showHud("💬", c.label) }
        }
        trackDialog = AlertDialog.Builder(this)
            .setTitle("Audio & Subtitles")
            .setItems(items.toTypedArray()) { d, which -> actions[which](); d.dismiss() }
            .setNegativeButton("Close", null)
            .create()
        trackDialog?.show()
    }

    private fun reportStatusToPhone() {
        val host = phoneHost ?: return
        try {
            val isPlaying = isPlaybackPlaying
            val dur = currentPlaybackDuration
            val pos = currentPlaybackPosition
            val pState = playerPlaybackState

            val duration = if (dur > 0) dur / 1000.0 else 0.0
            val current = if (pos > 0) pos / 1000.0 else 0.0
            val statusStr = if (!isPlayerActive) "idle"
                else if (pState == Player.STATE_BUFFERING) "buffering"
                else if (pState == Player.STATE_ENDED) "ended"
                else if (isPlaying) "playing" else "paused"

            val json = JSONObject().apply {
                put("status", statusStr)
                put("currentTime", current)
                put("duration", duration)
                put("volume", currentVolume.toDouble())
                put("muted", isMuted)
                put("playbackRate", currentSpeed.toDouble())
                put("aspectRatio", currentAspect)
                put("title", currentTitle)
            }

            val url = URL("http://${formatHost(host)}:$phonePort/api/status")
            val conn = (url.openConnection() as HttpURLConnection).apply {
                requestMethod = "POST"
                doOutput = true
                connectTimeout = 800
                readTimeout = 800
                setRequestProperty("Content-Type", "application/json")
            }
            val writer = OutputStreamWriter(conn.outputStream)
            writer.write(json.toString())
            writer.flush()
            writer.close()
            conn.responseCode
            conn.disconnect()
        } catch (_: Exception) {}
    }

    // Physical TV Remote Hardware Keys Handling.
    // Handled in dispatchKeyEvent so no focused view can swallow them first, and both
    // DOWN and UP are consumed so the system never re-routes an unhandled UP as a media key.
    private val toggleKeys = setOf(
        KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_NUMPAD_ENTER,
        KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE, KeyEvent.KEYCODE_HEADSETHOOK, KeyEvent.KEYCODE_SPACE,
        KeyEvent.KEYCODE_MEDIA_PLAY, KeyEvent.KEYCODE_MEDIA_PAUSE,
        KeyEvent.KEYCODE_MEDIA_AUDIO_TRACK, KeyEvent.KEYCODE_CAPTIONS,
        KeyEvent.KEYCODE_PROG_RED, KeyEvent.KEYCODE_PROG_GREEN, KeyEvent.KEYCODE_PROG_YELLOW,
        KeyEvent.KEYCODE_MENU, KeyEvent.KEYCODE_INFO
    )

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        // Let the track dialog handle its own D-pad navigation.
        if (trackDialog?.isShowing == true) return super.dispatchKeyEvent(event)
        if (event.keyCode in toggleKeys) {
            if (event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 0) {
                handleRemoteKey(event.keyCode, event)
            } else if (event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 3 &&
                (event.keyCode == KeyEvent.KEYCODE_DPAD_CENTER || event.keyCode == KeyEvent.KEYCODE_ENTER)) {
                // Long-press OK: open the audio/subtitle menu. Undo the toggle from the first press.
                executeRemoteCommand("toggle", 0.0, "")
                executeRemoteCommand("tracks", 0.0, "")
            }
            return true
        }
        return super.dispatchKeyEvent(event)
    }

    private fun handleRemoteKey(keyCode: Int, event: KeyEvent) {
        when (keyCode) {
            KeyEvent.KEYCODE_MEDIA_PLAY -> executeRemoteCommand("play", 0.0, "")
            KeyEvent.KEYCODE_MEDIA_PAUSE -> executeRemoteCommand("pause", 0.0, "")
            KeyEvent.KEYCODE_MEDIA_AUDIO_TRACK, KeyEvent.KEYCODE_PROG_GREEN -> executeRemoteCommand("cycleAudio", 0.0, "")
            KeyEvent.KEYCODE_CAPTIONS, KeyEvent.KEYCODE_PROG_YELLOW -> executeRemoteCommand("cycleSubtitle", 0.0, "")
            KeyEvent.KEYCODE_MENU, KeyEvent.KEYCODE_INFO, KeyEvent.KEYCODE_PROG_RED -> {
                if (isPlayerActive) executeRemoteCommand("tracks", 0.0, "") else executeRemoteCommand("menu", 0.0, "")
            }
            else -> executeRemoteCommand("toggle", 0.0, "")
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        when (keyCode) {
            KeyEvent.KEYCODE_DPAD_LEFT,
            KeyEvent.KEYCODE_MEDIA_REWIND -> {
                executeRemoteCommand("seekRelative", -10.0, "")
                return true
            }
            KeyEvent.KEYCODE_DPAD_RIGHT,
            KeyEvent.KEYCODE_MEDIA_FAST_FORWARD -> {
                executeRemoteCommand("seekRelative", 10.0, "")
                return true
            }
            KeyEvent.KEYCODE_DPAD_UP,
            KeyEvent.KEYCODE_VOLUME_UP -> {
                executeRemoteCommand("volumeRelative", 0.05, "")
                return true
            }
            KeyEvent.KEYCODE_DPAD_DOWN,
            KeyEvent.KEYCODE_VOLUME_DOWN -> {
                executeRemoteCommand("volumeRelative", -0.05, "")
                return true
            }
            KeyEvent.KEYCODE_BACK,
            KeyEvent.KEYCODE_MEDIA_STOP -> {
                if (playerView.visibility == View.VISIBLE) {
                    executeRemoteCommand("stop", 0.0, "")
                    return true
                }
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    override fun onDestroy() {
        isPolling = false
        mainHandler.removeCallbacks(clockRunnable)
        mainHandler.removeCallbacks(osdHideRunnable)
        mainHandler.removeCallbacks(hudHideRunnable)
        trackDialog?.dismiss()
        try { discoveryListener?.let { nsdManager.stopServiceDiscovery(it) } } catch (_: Exception) {}
        exoPlayer?.release()
        exoPlayer = null
        super.onDestroy()
    }
}

EOF

cat << 'EOF' > tv/src/main/java/com/example/lancasttv/VdoRemoteImeService.kt
package com.example.lancasttv

import android.inputmethodservice.InputMethodService
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.os.Handler
import android.os.Looper
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class VdoRemoteImeService : InputMethodService() {

    private val handler = Handler(Looper.getMainLooper())
    private var isPolling = false
    private var lastSeq = 0
    private var phoneHost: String? = null
    private var phonePort: Int = 5050
    private var nsdManager: NsdManager? = null
    private var discoveryListener: NsdManager.DiscoveryListener? = null
    private var infoView: TextView? = null

    override fun onCreate() {
        super.onCreate()
        nsdManager = getSystemService(NSD_SERVICE) as? NsdManager
        startNsdDiscovery()
    }

    override fun onCreateInputView(): View {
        val root = FrameLayout(this).apply {
            layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
            )
            setBackgroundColor(android.graphics.Color.parseColor("#E60F131C"))
            setPadding(32, 20, 32, 20)
        }

        infoView = TextView(this).apply {
            text = "⌨️ VDO Remote Keyboard • Type on phone or use TV remote"
            setTextColor(android.graphics.Color.parseColor("#8AB4F8"))
            textSize = 16f
            gravity = Gravity.CENTER
            setPadding(16, 12, 16, 12)
        }
        root.addView(infoView, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT))
        return root
    }

    override fun onStartInputView(info: android.view.inputmethod.EditorInfo?, restarting: Boolean) {
        super.onStartInputView(info, restarting)
        startStatePolling()
    }

    override fun onFinishInputView(finishingInput: Boolean) {
        super.onFinishInputView(finishingInput)
        stopStatePolling()
    }

    private fun startNsdDiscovery() {
        discoveryListener = object : NsdManager.DiscoveryListener {
            override fun onDiscoveryStarted(regType: String) {}
            override fun onServiceFound(service: NsdServiceInfo) {
                val isTarget = service.serviceType.contains("_vdocast") || service.serviceType.contains("_lancast")
                if (isTarget) {
                    nsdManager?.resolveService(service, object : NsdManager.ResolveListener {
                        override fun onResolveFailed(info: NsdServiceInfo, errorCode: Int) {}
                        override fun onServiceResolved(info: NsdServiceInfo) {
                            phoneHost = info.host?.hostAddress
                            phonePort = info.port
                        }
                    })
                }
            }
            override fun onServiceLost(service: NsdServiceInfo) {}
            override fun onDiscoveryStopped(serviceType: String) {}
            override fun onStartDiscoveryFailed(serviceType: String, errorCode: Int) {}
            override fun onStopDiscoveryFailed(serviceType: String, errorCode: Int) {}
        }
        try {
            nsdManager?.discoverServices("_vdocast._tcp.", NsdManager.PROTOCOL_DNS_SD, discoveryListener)
        } catch (_: Exception) {}
    }

    private fun startStatePolling() {
        if (isPolling) return
        isPolling = true
        Thread {
            while (isPolling) {
                val host = phoneHost
                if (host != null) {
                    try {
                        val url = URL("http://$host:$phonePort/api/state")
                        val conn = (url.openConnection() as HttpURLConnection).apply {
                            connectTimeout = 1200
                            readTimeout = 1200
                        }
                        if (conn.responseCode == 200) {
                            val reader = BufferedReader(InputStreamReader(conn.inputStream))
                            val resp = reader.readText()
                            reader.close()
                            val json = JSONObject(resp)
                            val seq = json.optInt("seq", 0)
                            if (seq != lastSeq) {
                                lastSeq = seq
                                val cmd = json.optString("cmd", "")
                                val strVal = json.optString("strVal", "")
                                handler.post { handleCommand(cmd, strVal) }
                            }
                        }
                        conn.disconnect()
                    } catch (_: Exception) {}
                }
                try { Thread.sleep(200) } catch (_: Exception) {}
            }
        }.start()
    }

    private fun stopStatePolling() {
        isPolling = false
    }

    private fun handleCommand(cmd: String, strVal: String) {
        val ic = currentInputConnection
        when (cmd) {
            "type" -> {
                ic?.commitText(strVal, 1)
                injectShellText(strVal)
            }
            "typeAndEnter" -> {
                ic?.commitText(strVal, 1)
                ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_ENTER))
                ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_ENTER))
                injectShellText(strVal)
                injectShellKey(KeyEvent.KEYCODE_ENTER)
            }
            "home" -> {
                injectShellKey(KeyEvent.KEYCODE_HOME)
            }
            "back" -> {
                ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK))
                ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_BACK))
                injectShellKey(KeyEvent.KEYCODE_BACK)
            }
            "key" -> {
                when (strVal.lowercase()) {
                    "backspace" -> {
                        ic?.deleteSurroundingText(1, 0)
                        injectShellKey(KeyEvent.KEYCODE_DEL)
                    }
                    "enter" -> {
                        ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_ENTER))
                        ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_ENTER))
                        injectShellKey(KeyEvent.KEYCODE_ENTER)
                    }
                    "space" -> {
                        ic?.commitText(" ", 1)
                        injectShellKey(KeyEvent.KEYCODE_SPACE)
                    }
                    "clear" -> {
                        ic?.deleteSurroundingText(100, 100)
                    }
                    "home" -> {
                        injectShellKey(KeyEvent.KEYCODE_HOME)
                    }
                    "back" -> {
                        ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK))
                        ic?.sendKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_BACK))
                        injectShellKey(KeyEvent.KEYCODE_BACK)
                    }
                }
            }
        }
    }

    private fun injectShellText(text: String) {
        try {
            val safe = text.replace(" ", "%s").replace("'", "\\'")
            Runtime.getRuntime().exec(arrayOf("sh", "-c", "input text '$safe'"))
        } catch (_: Exception) {}
    }

    private fun injectShellKey(keyCode: Int) {
        try {
            Runtime.getRuntime().exec(arrayOf("sh", "-c", "input keyevent $keyCode"))
        } catch (_: Exception) {}
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        return super.onKeyDown(keyCode, event)
    }

    override fun onDestroy() {
        stopStatePolling()
        try { discoveryListener?.let { nsdManager?.stopServiceDiscovery(it) } } catch (_: Exception) {}
        super.onDestroy()
    }
}
EOF

# Generate release keystore if not exists
if [ ! -f release.keystore ]; then
    keytool -genkeypair -v -keystore release.keystore -alias vdocast -keyalg RSA -keysize 2048 -validity 10000 -storepass vdocast -keypass vdocast -dname "CN=VDOCast, O=VDOCast, C=US"
fi

gradle wrapper --gradle-version 8.7
chmod +x gradlew
./gradlew :app:assembleRelease :tv:assembleRelease

mv app/build/outputs/apk/release/app-release.apk app/build/outputs/apk/release/vdo-remote-release.apk 2>/dev/null || true
mv tv/build/outputs/apk/release/tv-release.apk tv/build/outputs/apk/release/vdo-tv-release.apk 2>/dev/null || true
