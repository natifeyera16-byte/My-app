package com.example.telebirrbybr7

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Person
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.drawable.Icon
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

    // Draws the exact 127 Messages dark-grey circular contact avatar with light-grey person icon
    private fun create127AvatarBitmap(): Bitmap {
        val size = 128
        val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.parseColor("#35383A")
            style = Paint.Style.FILL
        }

        val personPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.parseColor("#9AA0A6")
            style = Paint.Style.FILL
        }

        // Outer circular dark background
        canvas.drawCircle(64f, 64f, 64f, bgPaint)

        // Person head
        canvas.drawCircle(64f, 47f, 17.5f, personPaint)

        // Person shoulders neatly clipped to an inner circle matching Google Messages 127 icon
        canvas.save()
        val innerClip = Path().apply {
            addCircle(64f, 64f, 46f, Path.Direction.CW)
        }
        canvas.clipPath(innerClip)
        canvas.drawOval(RectF(28f, 72f, 100f, 124f), personPaint)
        canvas.restore()

        return bitmap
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

        val avatarBitmap = create127AvatarBitmap()

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, notifChannelId)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
                .setPriority(Notification.PRIORITY_HIGH)
                .setDefaults(Notification.DEFAULT_ALL)
        }

        builder
            .setSmallIcon(android.R.drawable.sym_action_chat)
            .setLargeIcon(avatarBitmap)
            .setContentTitle(title)
            .setContentText(body)
            .setAutoCancel(true)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val me = Person.Builder().setName("Me").build()
            val sender127 = Person.Builder()
                .setName(title)
                .setIcon(Icon.createWithBitmap(avatarBitmap))
                .build()
            val style = Notification.MessagingStyle(me)
                .addMessage(body, System.currentTimeMillis(), sender127)
            builder.setStyle(style)
        } else {
            builder.setStyle(Notification.BigTextStyle().bigText(body))
        }

        manager.notify((System.currentTimeMillis() and 0x7fffffff).toInt(), builder.build())
    }
}
