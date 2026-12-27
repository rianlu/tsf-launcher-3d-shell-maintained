package com.tsf.shell.widget.message.service;

import android.os.IInterface;
import android.os.RemoteException;

public interface MessageInterface extends IInterface {
    byte[] getMessgae(int index, int count) throws RemoteException;
    byte[] getContactImage(String address) throws RemoteException;
    int getUnreadSmsCount() throws RemoteException;
}
