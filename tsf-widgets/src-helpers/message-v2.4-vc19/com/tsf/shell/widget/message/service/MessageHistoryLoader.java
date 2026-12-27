package com.tsf.shell.widget.message.service;

import android.os.RemoteException;
import android.os.TransactionTooLargeException;
import com.tsf.shell.widget.message.paper.MessageItem;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.ArrayList;

public final class MessageHistoryLoader {
    private static final int PAGE_SIZE = 32;

    private MessageHistoryLoader() {
    }

    public static MessageItem[] load(MessageInterface service)
            throws IOException, ClassNotFoundException, RemoteException {
        ArrayList<MessageItem> items = new ArrayList<MessageItem>();
        int offset = 0;
        int pageSize = PAGE_SIZE;
        while (true) {
            byte[] data;
            try {
                data = service.getMessgae(offset, pageSize);
            } catch (TransactionTooLargeException error) {
                if (pageSize == 1) {
                    throw error;
                }
                pageSize = Math.max(1, pageSize / 2);
                continue;
            }
            if (data == null) {
                throw new IOException("SMS history page unavailable at " + offset);
            }
            ObjectInputStream input = new ObjectInputStream(new ByteArrayInputStream(data));
            MessageItem[] page;
            try {
                page = (MessageItem[]) input.readObject();
            } finally {
                input.close();
            }
            if (page == null || page.length > pageSize) {
                throw new IOException("Invalid SMS history page at " + offset);
            }
            for (MessageItem item : page) {
                if (item == null) {
                    throw new IOException("Empty SMS history item at " + offset);
                }
                items.add(item);
            }
            offset += page.length;
            if (page.length < pageSize) {
                return items.toArray(new MessageItem[items.size()]);
            }
        }
    }
}
