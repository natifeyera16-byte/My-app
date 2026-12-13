package com.example.telebirrbybr7

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val channelName = "telebirr_127_notification"
    private val notifChannelId = "telebirr_127_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestPermission" -> {
                        if (Build.VERSION.SDK_INT >= 33) {
                            val permission = "android.permission.POST_NOTIFICATIONS"
                            if (checkSelfPermission(permission) != PackageManager.PERMISSION_GRANTED) {
                                requestPermissions(arrayOf(permission), 1001)
                            }
                        }
                        result.success(true)
                    }

                    "show127Notification" -> {
                        val title = call.argument<String>("title") ?: "127"
                        val body = call.argument<String>("body") ?: ""
                        show127Notification(title, body)
                        result.success(true)
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun show127Notification(title: String, body: String) {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                notifChannelId,
                "127 Messages",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Telebirr transfer messages"
                enableVibration(true)
                vibrationPattern = longArrayOf(0, 220, 100, 220)
            }
            manager.createNotificationChannel(channel)
        }

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, notifChannelId)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
                .setPriority(Notification.PRIORITY_HIGH)
                .setDefaults(Notification.DEFAULT_ALL)
        }

        val notification = builder
            .setSmallIcon(android.R.drawable.sym_action_chat)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(Notification.BigTextStyle().bigText(body))
            .setAutoCancel(true)
            .build()

        manager.notify((System.currentTimeMillis() and 0x7fffffff).toInt(), notification)
    }
}
