package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.support.v4.view.ViewCompat;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.controls.widgets.colorButton;

/* JADX INFO: loaded from: classes.dex */
public class colorPickerAdvanced extends AlertDialog {
    ImageButton acceptHex;
    EditText bValue;
    int currBlueVal;
    int currGreenVal;
    int currRedVal;
    View dialogLayout;
    EditText gValue;
    EditText hexValue;
    boolean justifiedEdit;
    colorButton newColorButton;
    private DialogInterface.OnClickListener onClickListener;
    private final ColorPickedListener onColorSelectedListener;
    EditText rValue;

    public interface ColorPickedListener {
        void colorPicked(int i);
    }

    protected colorPickerAdvanced(Context context, int i, ColorPickedListener colorPickedListener) {
        super(context);
        this.justifiedEdit = false;
        this.currRedVal = 0;
        this.currGreenVal = 0;
        this.currBlueVal = 0;
        this.onClickListener = new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (i2 == -2) {
                    dialogInterface.dismiss();
                } else {
                    if (i2 != -1) {
                        return;
                    }
                    colorPickerAdvanced.this.onColorSelectedListener.colorPicked(colorPickerAdvanced.this.getCurrentColor());
                }
            }
        };
        this.onColorSelectedListener = colorPickedListener;
        this.dialogLayout = getLayoutInflater().inflate(R.layout.color_picker_advanced, (ViewGroup) null);
        setView(this.dialogLayout);
        setButton(-1, context.getString(android.R.string.ok), this.onClickListener);
        setButton(-2, context.getString(android.R.string.cancel), this.onClickListener);
        this.rValue = (EditText) this.dialogLayout.findViewById(R.id.rValue);
        this.gValue = (EditText) this.dialogLayout.findViewById(R.id.gValue);
        this.bValue = (EditText) this.dialogLayout.findViewById(R.id.bValue);
        this.hexValue = (EditText) this.dialogLayout.findViewById(R.id.hexVal);
        this.acceptHex = (ImageButton) this.dialogLayout.findViewById(R.id.acceptHex);
        this.rValue.addTextChangedListener(new TextWatcher() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.1
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int iCommitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.rValue);
                if (colorPickerAdvanced.this.currRedVal != iCommitEditTextValue) {
                    colorPickerAdvanced colorpickeradvanced2 = colorPickerAdvanced.this;
                    colorpickeradvanced2.currRedVal = iCommitEditTextValue;
                    colorpickeradvanced2.updateHexField();
                }
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }
        });
        this.gValue.addTextChangedListener(new TextWatcher() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int iCommitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.gValue);
                if (colorPickerAdvanced.this.currGreenVal != iCommitEditTextValue) {
                    colorPickerAdvanced colorpickeradvanced2 = colorPickerAdvanced.this;
                    colorpickeradvanced2.currGreenVal = iCommitEditTextValue;
                    colorpickeradvanced2.updateHexField();
                }
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }
        });
        this.bValue.addTextChangedListener(new TextWatcher() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.3
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int iCommitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.bValue);
                if (colorPickerAdvanced.this.currBlueVal != iCommitEditTextValue) {
                    colorPickerAdvanced colorpickeradvanced2 = colorPickerAdvanced.this;
                    colorpickeradvanced2.currBlueVal = iCommitEditTextValue;
                    colorpickeradvanced2.updateHexField();
                }
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }
        });
        this.hexValue.addTextChangedListener(new TextWatcher() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.4
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                if (colorPickerAdvanced.this.justifiedEdit) {
                    colorPickerAdvanced.this.justifiedEdit = false;
                } else {
                    colorPickerAdvanced.this.acceptHex.setVisibility(0);
                }
            }
        });
        this.acceptHex.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int currentColor;
                String string = colorPickerAdvanced.this.hexValue.getText().toString();
                try {
                    if (!string.startsWith("#")) {
                        string = "#" + string;
                    }
                    currentColor = Color.parseColor(string);
                } catch (IllegalArgumentException unused) {
                    currentColor = colorPickerAdvanced.this.getCurrentColor();
                    Toast.makeText(colorPickerAdvanced.this.getContext(), R.string.invalid_color, 0).show();
                }
                colorPickerAdvanced.this.setRGBFields(currentColor);
                colorPickerAdvanced.this.acceptHex.setVisibility(8);
                colorPickerAdvanced.this.updateHexField(currentColor);
            }
        });
        LinearLayout linearLayout = (LinearLayout) this.dialogLayout.findViewById(R.id.color_preview_layout);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dpToPixels(40), dpToPixels(40));
        int iDpToPixels = dpToPixels(3);
        layoutParams.rightMargin = iDpToPixels;
        layoutParams.leftMargin = iDpToPixels;
        layoutParams.topMargin = iDpToPixels;
        layoutParams.bottomMargin = iDpToPixels;
        layoutParams.gravity = 17;
        this.newColorButton = new colorButton(this.dialogLayout.getContext(), 1, i, null, false);
        linearLayout.addView(this.newColorButton, 0, layoutParams);
        setRGBFields(i);
        updateHexField(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getCurrentColor() {
        return Color.rgb(this.currRedVal, this.currGreenVal, this.currBlueVal);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateHexField(int i) {
        String str;
        this.justifiedEdit = true;
        try {
            str = String.format("%06X", Integer.valueOf(i & ViewCompat.MEASURED_SIZE_MASK));
        } catch (Exception unused) {
            str = null;
        }
        if (str != null) {
            this.hexValue.setText(str);
            EditText editText = this.hexValue;
            editText.setSelection(editText.getText().length());
        }
        this.newColorButton.setDisplayColor(Color.rgb(this.currRedVal, this.currGreenVal, this.currBlueVal));
    }

    int commitEditTextValue(EditText editText) {
        int i;
        if (editText == null || editText.getText() == null) {
            return 0;
        }
        boolean z = true;
        try {
            i = Integer.parseInt(editText.getText().toString());
        } catch (Exception unused) {
            z = false;
            i = 0;
        }
        if (z && i >= 0 && i <= 255) {
            return i;
        }
        int iMax = Math.max(Math.min(i, 255), 0);
        editText.setText(String.valueOf(iMax));
        editText.setSelection(editText.getText().length());
        return iMax;
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, this.dialogLayout.getResources().getDisplayMetrics());
    }

    void setRGBFields(int i) {
        this.currRedVal = Color.red(i);
        this.currGreenVal = Color.green(i);
        this.currBlueVal = Color.blue(i);
        this.gValue.setText(String.valueOf(this.currGreenVal));
        this.bValue.setText(String.valueOf(this.currBlueVal));
        this.rValue.setText(String.valueOf(this.currRedVal));
    }

    void updateHexField() {
        updateHexField(getCurrentColor());
    }
}
