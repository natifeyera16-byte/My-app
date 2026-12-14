package com.example.telebirrbybr7

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Person
import android.app.RemoteInput
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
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

    // Exact 127 Messages dark-grey circular contact avatar with light-grey person icon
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

        canvas.drawCircle(64f, 64f, 64f, bgPaint)
        canvas.drawCircle(64f, 47f, 17.5f, personPaint)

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
                "Messages",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Incoming SMS messages"
                enableVibration(true)
                vibrationPattern = longArrayOf(0, 220, 100, 220)
            }
            manager.createNotificationChannel(channel)
        }

        val notifId = (System.currentTimeMillis() and 0x3fffffff).toInt()
        val avatarBitmap = create127AvatarBitmap()
        val messagesBlue = Color.parseColor("#8AB4F8")

        val flagImmutable = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) 0x04000000 else 0
        val flagMutable = if (Build.VERSION.SDK_INT >= 31) 0x02000000 else 0

        val markReadIntent = Intent(this, TelebirrNotifReceiver::class.java).apply {
            action = "ACTION_MARK_READ"
            putExtra("notif_id", notifId)
        }
        val markReadPending = PendingIntent.getBroadcast(
            this,
            notifId + 1,
            markReadIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or flagImmutable
        )

        val replyIntent = Intent(this, TelebirrNotifReceiver::class.java).apply {
            action = "ACTION_REPLY"
            putExtra("notif_id", notifId)
        }
        val replyPending = PendingIntent.getBroadcast(
            this,
            notifId + 2,
            replyIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or flagMutable
        )
        val remoteInput = RemoteInput.Builder("key_text_reply")
            .setLabel("Reply")
            .build()

        val remindIntent = Intent(this, TelebirrNotifReceiver::class.java).apply {
            action = "ACTION_REMIND"
            putExtra("notif_id", notifId)
        }
        val remindPending = PendingIntent.getBroadcast(
            this,
            notifId + 3,
            remindIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or flagImmutable
        )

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
            .setColor(messagesBlue)
            .setLargeIcon(avatarBitmap)
            .setContentTitle(title)
            .setContentText(body)
            .setWhen(System.currentTimeMillis())
            .setShowWhen(true)
            .setCategory(Notification.CATEGORY_MESSAGE)
            .setAutoCancel(true)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            builder.addAction(
                Notification.Action.Builder(null, "Mark as read", markReadPending).build()
            )
            builder.addAction(
                Notification.Action.Builder(null, "Reply", replyPending)
                    .addRemoteInput(remoteInput)
                    .build()
            )
            builder.addAction(
                Notification.Action.Builder(null, "Remind 1 hr", remindPending).build()
            )
        } else {
            @Suppress("DEPRECATION")
            builder.addAction(0, "Mark as read", markReadPending)
            @Suppress("DEPRECATION")
            builder.addAction(
                Notification.Action.Builder(0, "Reply", replyPending)
                    .addRemoteInput(remoteInput)
                    .build()
            )
            @Suppress("DEPRECATION")
            builder.addAction(0, "Remind 1 hr", remindPending)
        }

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

        manager.notify(notifId, builder.build())
    }
}

class TelebirrNotifReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val notifId = intent.getIntExtra("notif_id", -1)
        if (notifId != -1) {
            val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            manager.cancel(notifId)
        }
    }
}
