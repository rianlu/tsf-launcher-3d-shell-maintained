package com.tsf.shell.widget.message.paper;

import java.io.Serializable;

public class MessageItem implements Serializable {
    private static final long serialVersionUID = 1L;
    public String address;
    public String body;
    public int id;
    public boolean isMMS;
    public long longDate;
    public String name;
    public int person;
    public int read;
    public String strDate;
    public int type;
}
