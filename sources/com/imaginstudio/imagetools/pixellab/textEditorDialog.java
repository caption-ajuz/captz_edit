package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;

/* JADX INFO: loaded from: classes.dex */
public class textEditorDialog extends AlertDialog {
    EditText editArea;
    private final onTextChangedListener onTextChangedL;
    boolean up;

    public interface onTextChangedListener {
        void onTextDone(String str);
    }

    public textEditorDialog(Context context, String str, onTextChangedListener ontextchangedlistener) {
        super(context);
        this.up = false;
        this.onTextChangedL = ontextchangedlistener;
        View viewInflate = getLayoutInflater().inflate(R.layout.text_editor_dialog, (ViewGroup) null);
        setView(viewInflate);
        this.editArea = (EditText) viewInflate.findViewById(R.id.text_editor_dialog);
        this.editArea.setPadding(15, 15, 15, 15);
        this.editArea.append(str);
        this.editArea.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.1
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z) {
                if (z) {
                    textEditorDialog.this.getWindow().setSoftInputMode(5);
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
                if (textEditorDialog.this.up) {
                    int selectionStart = textEditorDialog.this.editArea.getSelectionStart();
                    textEditorDialog.this.editArea.setText(textEditorDialog.this.editArea.getText().toString().toLowerCase());
                    textEditorDialog.this.editArea.setSelection(selectionStart);
                    textEditorDialog.this.up = false;
                } else {
                    int selectionStart2 = textEditorDialog.this.editArea.getSelectionStart();
                    textEditorDialog.this.editArea.setText(textEditorDialog.this.editArea.getText().toString().toUpperCase());
                    textEditorDialog.this.editArea.setSelection(selectionStart2);
                    textEditorDialog.this.up = true;
                }
            }
        });
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                textEditorDialog.this.editArea.getText().clear();
                textEditorDialog.this.up = false;
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.textEditorDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                textEditorDialog.this.dismiss();
            }
        });
        this.editArea.setFocusable(true);
        this.editArea.requestFocus();
        try {
            ((InputMethodManager) getContext().getSystemService("input_method")).showSoftInput(this.editArea, 2);
        } catch (Exception unused) {
        }
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getContext().getResources().getDisplayMetrics());
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setSoftInputMode(4);
        getWindow().setFlags(1024, 1024);
    }
}
