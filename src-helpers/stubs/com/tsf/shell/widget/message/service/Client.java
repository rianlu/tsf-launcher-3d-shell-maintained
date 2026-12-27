package com.tsf.shell.widget.message.service;

import android.os.RemoteException;

public class Client {
    public interface ServRunnable {
        void run(MessageInterface service) throws RemoteException;
    }
}
