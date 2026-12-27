package com.tsf.shell.widget.message.service;

import android.content.Context;
import android.content.Intent;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Handler;
import android.util.Log;

public final class MessageServiceObserver extends ContentObserver implements Runnable {
    private static final String ACTION = "com.tsf.shell.widget.message.service.onMessageChange";
    private static final long DEBOUNCE_MS = 350;
    private final Context context;
    private final Handler handler;
    private boolean registered;
    private boolean closed;

    public MessageServiceObserver(Context context, Handler handler) {
        super(handler);
        this.context = context;
        this.handler = handler;
    }

    public void register() {
        try {
            context.getContentResolver().registerContentObserver(Uri.parse("content://sms"), true, this);
            registered = true;
            context.getContentResolver().registerContentObserver(Uri.parse("content://mms-sms"), true, this);
        } catch (RuntimeException error) {
            Log.w("TSFMessage", "SMS observer registration failed", error);
        }
    }

    @Override public void onChange(boolean selfChange) {
        if (!closed) {
            handler.removeCallbacks(this);
            handler.postDelayed(this, DEBOUNCE_MS);
        }
    }

    @Override public void onChange(boolean selfChange, Uri uri) {
        onChange(selfChange);
    }

    @Override public void run() {
        if (!closed) {
            context.sendBroadcast(new Intent(ACTION).setPackage("com.tsf.shell"));
        }
    }

    public void close() {
        closed = true;
        handler.removeCallbacks(this);
        if (registered) {
            context.getContentResolver().unregisterContentObserver(this);
            registered = false;
        }
    }
}
