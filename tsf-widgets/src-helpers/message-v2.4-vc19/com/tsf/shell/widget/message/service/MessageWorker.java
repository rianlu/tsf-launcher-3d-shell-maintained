package com.tsf.shell.widget.message.service;

import android.os.RemoteException;
import android.util.Log;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class MessageWorker {
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();

    private MessageWorker() {
    }

    public static void execute(final Client.ServRunnable task, final MessageInterface service) {
        WORKER.execute(new Runnable() {
            @Override public void run() {
                try {
                    task.run(service);
                } catch (RemoteException error) {
                    Log.w("TSFMessage", "SMS service request failed", error);
                }
            }
        });
    }
}
