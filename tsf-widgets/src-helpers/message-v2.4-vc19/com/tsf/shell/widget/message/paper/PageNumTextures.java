package com.tsf.shell.widget.message.paper;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.TextPaint;
import com.censivn.C3DEngine.api.core.VTextureManager;
import com.censivn.C3DEngine.api.element.TextureElement;
import com.tsf.shell.widget.message.MessageWidget;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

public final class PageNumTextures {
    private static final int MAX_CACHE_SIZE = 64;
    private static final LinkedHashMap<Integer, Entry> CACHE =
            new LinkedHashMap<Integer, Entry>(MAX_CACHE_SIZE, 0.75f, true);
    private static VTextureManager manager;

    private static final class Entry {
        int total = -1;
        TextureElement texture;
    }

    public PageNumTextures() {
    }

    public static TextureElement get(int page) {
        VTextureManager current = MessageWidget.mTextureManager;
        if (manager != current) {
            CACHE.clear();
            manager = current;
        }
        Integer key = Integer.valueOf(page);
        Entry entry = CACHE.get(key);
        if (entry == null) {
            entry = new Entry();
            CACHE.put(key, entry);
        }
        int total = Math.max(0, PaperRecangle.MessageSize);
        boolean present = entry.texture != null && manager.contains(entry.texture);
        if (entry.total != total || !present) {
            String label = (page + 1) + "/" + total;
            TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
            paint.setTextSize(18.0f);
            paint.setColor(0xffcccccc);
            paint.setTextAlign(Paint.Align.CENTER);
            int width = Math.max(50, (int) Math.ceil(paint.measureText(label)) + 6);
            Bitmap bitmap = Bitmap.createBitmap(width, 30, Bitmap.Config.ARGB_8888);
            try {
                Paint.FontMetrics metrics = paint.getFontMetrics();
                new Canvas(bitmap).drawText(label, width / 2.0f,
                        (30 - metrics.bottom - metrics.top) / 2.0f, paint);
                if (present) {
                    manager.replaceTexture(entry.texture, bitmap);
                } else {
                    entry.texture = manager.createTexture(bitmap, true);
                }
                entry.total = total;
            } finally {
                bitmap.recycle();
            }
        }
        if (CACHE.size() > MAX_CACHE_SIZE) {
            Iterator<Map.Entry<Integer, Entry>> iterator = CACHE.entrySet().iterator();
            Entry oldest = iterator.next().getValue();
            iterator.remove();
            if (oldest.texture != null) {
                manager.deleteTexture(oldest.texture);
            }
        }
        return entry.texture;
    }
}
