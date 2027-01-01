package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Bundle;
import android.text.Editable;
import android.util.TypedValue;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.PopupMenu;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.malayalam.MalayalamFontConverter;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class textEditorDialog extends AlertDialog {
    private static final int MENU_ID_UNICODE_TO_FML = 1;
    private static final int MENU_ID_UNICODE_TO_ML = 2;
    private static final int MENU_ID_LEGACY_TO_UNICODE = 3;

    private final String currentFontPath;
    EditText editArea;
    private final onTextChangedListener onTextChangedL;

    public interface onTextChangedListener {
        void onTextDone(String str);
    }

    public textEditorDialog(Context context, String str, onTextChangedListener ontextchangedlistener) {
        this(context, str, null, ontextchangedlistener);
    }

    public textEditorDialog(Context context, String str, String currentFontPath, onTextChangedListener ontextchangedlistener) {
        super(context);
        this.currentFontPath = currentFontPath;
        this.onTextChangedL = ontextchangedlistener;
        View viewInflate = getLayoutInflater().inflate(R.layout.text_editor_dialog, (ViewGroup) null);
        setView(viewInflate);
        this.editArea = (EditText) viewInflate.findViewById(R.id.text_editor_dialog);
        this.editArea.setPadding(15, 15, 15, 15);
        this.editArea.append(str);
        this.editArea.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.1
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z) {
                if (z && textEditorDialog.this.getWindow() != null) {
                    textEditorDialog.this.getWindow().setSoftInputMode(21);
                }
            }
        });
        Button button = (Button) viewInflate.findViewById(R.id.Edit_text_Ok);
        Button button2 = (Button) viewInflate.findViewById(R.id.Edit_text_Cancel);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!textEditorDialog.this.editArea.getText().toString().isEmpty()) {
                    textEditorDialog.this.onTextChangedL.onTextDone(textEditorDialog.this.editArea.getText().toString());
                }
                textEditorDialog.this.dismiss();
            }
        });
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.Edit_text_Clear);
        ((ImageButton) viewInflate.findViewById(R.id.Edit_text_switch)).setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                textEditorDialog.this.cycleTextCase();
            }
        });
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                textEditorDialog.this.editArea.getText().clear();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                textEditorDialog.this.dismiss();
            }
        });
        View malayalamButton = viewInflate.findViewById(R.id.Edit_text_malayalam);
        if (malayalamButton != null) {
            malayalamButton.setOnClickListener(new View.OnClickListener() {
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    textEditorDialog.this.showMalayalamMenu(view);
                }
            });
        }
        this.editArea.setFocusable(true);
        this.editArea.requestFocus();
        try {
            ((InputMethodManager) getContext().getSystemService("input_method")).showSoftInput(this.editArea, 2);
        } catch (Exception unused) {
        }
    }

    private void cycleTextCase() {
        Editable editable = this.editArea.getText();
        if (editable == null || editable.length() == 0) {
            return;
        }
        String current = editable.toString();
        String upper = current.toUpperCase(Locale.ROOT);
        String title = toTitleCase(current);
        String result;
        if (current.equals(upper)) {
            result = upper.equals(title) ? current.toLowerCase(Locale.ROOT) : title;
        } else if (current.equals(title)) {
            result = current.toLowerCase(Locale.ROOT);
        } else {
            result = upper;
        }
        if (result.equals(current)) {
            return;
        }
        int selStart = this.editArea.getSelectionStart();
        int selEnd = this.editArea.getSelectionEnd();
        boolean hasSelection = selStart >= 0 && selEnd >= 0 && selStart != selEnd;
        editable.replace(0, editable.length(), result);
        if (hasSelection) {
            int start = Math.min(Math.min(selStart, selEnd), result.length());
            int end = Math.min(Math.max(selStart, selEnd), result.length());
            this.editArea.setSelection(start, end);
        } else {
            int cursor = Math.min(Math.max(selStart, 0), result.length());
            this.editArea.setSelection(cursor);
        }
    }

    private static String toTitleCase(String input) {
        String lower = input.toLowerCase(Locale.ROOT);
        StringBuilder sb = new StringBuilder(lower.length());
        boolean capitalizeNext = true;
        for (int i = 0; i < lower.length(); i++) {
            char c = lower.charAt(i);
            if (Character.isWhitespace(c)) {
                sb.append(c);
                capitalizeNext = true;
            } else if (capitalizeNext && Character.isLetter(c)) {
                sb.append(Character.toUpperCase(c));
                capitalizeNext = false;
            } else {
                sb.append(c);
                if (Character.isLetterOrDigit(c)) {
                    capitalizeNext = false;
                } else if (c != '\'' && c != '\u2019') {
                    capitalizeNext = true;
                }
            }
        }
        return sb.toString();
    }

    private void showMalayalamMenu(View anchor) {
        PopupMenu popup = new PopupMenu(getContext(), anchor);
        Menu menu = popup.getMenu();
        menu.add(0, MENU_ID_UNICODE_TO_FML, 0, R.string.malayalam_unicode_to_fml);
        menu.add(0, MENU_ID_UNICODE_TO_ML, 1, R.string.malayalam_unicode_to_ml);
        menu.add(0, MENU_ID_LEGACY_TO_UNICODE, 2, R.string.malayalam_legacy_to_unicode);
        popup.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() {
            @Override
            public boolean onMenuItemClick(MenuItem item) {
                textEditorDialog.this.applyMalayalamConversion(item.getItemId());
                return true;
            }
        });
        popup.show();
    }

    private void applyMalayalamConversion(int menuId) {
        Editable editable = this.editArea.getText();
        if (editable == null || editable.length() == 0) {
            return;
        }
        int selStart = this.editArea.getSelectionStart();
        int selEnd = this.editArea.getSelectionEnd();
        boolean hasSelection = selStart >= 0 && selEnd >= 0 && selStart != selEnd;
        int start = hasSelection ? Math.min(selStart, selEnd) : 0;
        int end = hasSelection ? Math.max(selStart, selEnd) : editable.length();
        if (start >= end) {
            return;
        }

        String source = editable.subSequence(start, end).toString();
        String converted;
        int hintResId = 0;

        if (menuId == MENU_ID_UNICODE_TO_FML) {
            converted = MalayalamFontConverter.toFml(source);
            if (!MalayalamFontConverter.isFmlFontPath(this.currentFontPath)) {
                hintResId = R.string.malayalam_hint_select_fml;
            }
        } else if (menuId == MENU_ID_UNICODE_TO_ML) {
            converted = MalayalamFontConverter.toMl(source);
            if (!MalayalamFontConverter.isMlLegacyFontPath(this.currentFontPath)) {
                hintResId = R.string.malayalam_hint_select_ml;
            }
        } else if (menuId == MENU_ID_LEGACY_TO_UNICODE) {
            converted = MalayalamFontConverter.fromLegacy(source);
            if (MalayalamFontConverter.isAnyLegacyMalayalamFontPath(this.currentFontPath)) {
                hintResId = R.string.malayalam_hint_select_unicode;
            }
        } else {
            return;
        }

        if (!converted.equals(source)) {
            editable.replace(start, end, converted);
            if (hasSelection) {
                int newEnd = Math.min(start + converted.length(), editable.length());
                this.editArea.setSelection(start, newEnd);
            } else {
                int newCursor = Math.min(Math.max(selStart, 0), editable.length());
                this.editArea.setSelection(newCursor);
            }
            if (hintResId != 0) {
                Toast.makeText(getContext(), hintResId, Toast.LENGTH_SHORT).show();
            }
        }
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getContext().getResources().getDisplayMetrics());
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getWindow() != null) {
            getWindow().setSoftInputMode(20);
            getWindow().setFlags(1024, 1024);
        }
    }
}
