package com.censivn.C3DEngine.api.core;

import android.graphics.Bitmap;
import com.censivn.C3DEngine.api.element.TextureElement;

public class VTextureManager {
    public boolean contains(TextureElement texture) { return false; }
    public TextureElement createTexture(Bitmap bitmap, boolean cached) { return null; }
    public void replaceTexture(TextureElement texture, Bitmap bitmap) { }
    public void deleteTexture(TextureElement texture) { }
}
