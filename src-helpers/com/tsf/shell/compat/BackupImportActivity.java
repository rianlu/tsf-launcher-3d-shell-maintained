package com.tsf.shell.compat;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;

/**
 * Translucent bridge Activity that opens Android's native SAF file picker
 * (ACTION_OPEN_DOCUMENT) so users can pick a .config backup from any folder
 * without manually creating /sdcard/TSFShell_data.
 */
public class BackupImportActivity extends Activity {
    private static final int REQUEST_PICK_BACKUP = 0x424B;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (savedInstanceState == null) {
            launchPicker();
        }
    }

    private void launchPicker() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        try {
            startActivityForResult(intent, REQUEST_PICK_BACKUP);
            return;
        } catch (ActivityNotFoundException ignored) {
        } catch (Throwable ignored) {
        }

        try {
            Intent fallback = new Intent(Intent.ACTION_GET_CONTENT);
            fallback.addCategory(Intent.CATEGORY_OPENABLE);
            fallback.setType("*/*");
            startActivityForResult(fallback, REQUEST_PICK_BACKUP);
        } catch (Throwable ignored) {
            Toast.makeText(this, BackupImportCompat.getNoPickerText(this), Toast.LENGTH_SHORT).show();
            finish();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQUEST_PICK_BACKUP && resultCode == RESULT_OK && data != null) {
            Uri uri = data.getData();
            if (uri != null) {
                BackupImportCompat.importBackupUriAsync(getApplicationContext(), uri);
            }
        }
        finish();
    }

    @Override
    public void finish() {
        super.finish();
        overridePendingTransition(0, 0);
    }
}
