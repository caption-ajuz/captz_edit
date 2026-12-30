package com.imaginstudio.imagetools.pixellab.font;

import android.content.Context;
import android.os.Bundle;
import android.os.Environment;
import android.support.v4.app.Fragment;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ListAdapter;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.PinnedSectionListView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.TinyDB;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;
import java.io.File;
import java.io.Serializable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class fontFragment extends Fragment implements fontListAdapter.AdapterCallback, Serializable {
    public static final transient String ARG_SECTION_NUMBER = "section_number";
    public static final transient String LAST_USED_FONT = "last_fonts";
    public static final transient String LAST_USED_USER_FONT = "last_userFonts";
    public static final transient int SECTION_FONTS = 0;
    public static final transient int SECTION_RECENT = 2;
    public static final transient int SECTION_USER_FONTS = 1;
    public static final transient String USER_FONT_DIRS = "userFontDirs";
    private transient View addFontsButton;
    private transient View changeDirsButton;
    private transient View clearSearch;
    private transient boolean fontListInvalidated;
    transient fontListAdapter listAdapter;
    transient PinnedSectionListView listView;
    private transient textSelector referenceToText;
    transient View rootView;
    private transient EditText searchBar;
    transient TextView warningFonts;
    transient TextView warningUserFonts;

    /* JADX INFO: Access modifiers changed from: private */
    public void copyFontsToStorage(ArrayList<File> arrayList) {
        String str = Environment.getExternalStorageDirectory().getAbsolutePath() + "/fonts";
        for (File file : arrayList) {
            try {
                commonFuncs.copyDirectory(file, new File(str, file.getName()));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        reloadFonts();
    }

    public static void hideKeyboardFrom(Context context, View view) {
        ((InputMethodManager) context.getSystemService("input_method")).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    public static fontFragment newInstance(int i, textSelector textselector) {
        fontFragment fontfragment = new fontFragment();
        fontfragment.setReferenceToText(textselector);
        Bundle bundle = new Bundle();
        bundle.putInt(ARG_SECTION_NUMBER, i);
        fontfragment.setArguments(bundle);
        return fontfragment;
    }

    @Override // android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // android.support.v4.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        super.onCreateView(layoutInflater, viewGroup, bundle);
        this.rootView = layoutInflater.inflate(R.layout.fragment_font_select, viewGroup, false);
        this.listView = (PinnedSectionListView) this.rootView.findViewById(R.id.font_listView);
        this.warningUserFonts = (TextView) this.rootView.findViewById(R.id.textview_warning_no_user_fonts);
        this.warningFonts = (TextView) this.rootView.findViewById(R.id.textview_warning_no_fonts);
        this.searchBar = (EditText) this.rootView.findViewById(R.id.searchFontsText);
        this.changeDirsButton = this.rootView.findViewById(R.id.changeFontDirs);
        this.addFontsButton = this.rootView.findViewById(R.id.addFonts);
        this.addFontsButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new FileChooserDialog(fontFragment.this.getActivity(), FileChooserDialog.ChooserType.FILES_CHOOSER, null, fontFragment.this.getString(R.string.add_selected), null, new String[]{"ttf", "otf"}, R.drawable.file_picker_font, R.drawable.file_picker_folder, new FileChooserDialog.ChooserListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.1.1
                    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserListener
                    public void onFileSelected(File file) {
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserListener
                    public void onSelectFiles(String str, ArrayList<File> arrayList) {
                        fontFragment.this.copyFontsToStorage(arrayList);
                    }
                }).show();
            }
        });
        this.changeDirsButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new FileChooserDialog(fontFragment.this.getActivity(), FileChooserDialog.ChooserType.DIRECTORY_CHOOSER, null, fontFragment.this.getString(R.string.add_directory), null, new String[]{"ttf", "otf"}, R.drawable.file_picker_font, R.drawable.file_picker_folder, new FileChooserDialog.ChooserListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.2.1
                    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserListener
                    public void onFileSelected(File file) {
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserListener
                    public void onSelectFiles(String str, ArrayList<File> arrayList) {
                        if (str.equals(appDefault.mainFontDir)) {
                            return;
                        }
                        TinyDB tinyDB = new TinyDB(fontFragment.this.getContext());
                        ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
                        list.remove(str);
                        list.add(0, str);
                        tinyDB.putList(fontFragment.USER_FONT_DIRS, list, true);
                        fontFragment.this.reloadFonts();
                    }
                }).show();
            }
        });
        this.clearSearch = this.rootView.findViewById(R.id.clearSearchFont);
        this.clearSearch.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                fontFragment.this.searchBar.getText().clear();
                fontFragment.hideKeyboardFrom(fontFragment.this.getActivity(), fontFragment.this.searchBar);
            }
        });
        this.searchBar.addTextChangedListener(new TextWatcher() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.4
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (editable.length() > 0) {
                    fontFragment.this.clearSearch.setVisibility(0);
                } else {
                    fontFragment.this.clearSearch.setVisibility(8);
                }
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                fontFragment.this.listAdapter.getFilter().filter(charSequence);
            }
        });
        this.rootView.findViewById(R.id.custom_fonts_options).setVisibility(getArguments().getInt(ARG_SECTION_NUMBER, 0) == 1 ? 0 : 8);
        this.listAdapter = new fontListAdapter(getActivity(), 0, this, new fontListAdapter.OnContentChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontFragment.5
            @Override // com.imaginstudio.imagetools.pixellab.font.fontListAdapter.OnContentChangeListener
            public void contentInvalidated() {
                fontFragment.this.reloadFonts();
            }
        });
        this.listView.setAdapter((ListAdapter) this.listAdapter);
        return this.rootView;
    }

    @Override // com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AdapterCallback
    public void onFontClicked(String str) {
        this.referenceToText.setFontToSelected(str);
    }

    @Override // android.support.v4.app.Fragment
    public void onPause() {
        super.onPause();
        this.fontListInvalidated = true;
    }

    @Override // android.support.v4.app.Fragment
    public void onResume() {
        super.onResume();
        if (getArguments().getInt(ARG_SECTION_NUMBER) == 1 && this.fontListInvalidated) {
            reloadFonts();
            this.fontListInvalidated = false;
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        reloadFonts();
    }

    void reloadFonts() {
        this.listAdapter.clear();
        int i = getArguments().getInt(ARG_SECTION_NUMBER);
        if (i == 0) {
            this.listAdapter.generateContentFor(0);
            if (!this.listAdapter.isEmpty() && this.listAdapter.hasActualItems) {
                this.warningFonts.setVisibility(8);
                return;
            }
            this.warningFonts.setVisibility(0);
            return;
        }
        if (i != 1) {
            if (i != 2) {
                return;
            }
            this.listAdapter.generateContentFor(2);
            return;
        }
        this.listAdapter.generateContentFor(1);
        if (!this.listAdapter.isEmpty() && this.listAdapter.hasActualItems) {
            this.warningUserFonts.setVisibility(8);
            return;
        }
        ArrayList<String> dirsImportFonts = fontListAdapter.getDirsImportFonts(getActivity());
        this.warningUserFonts.setText(R.string.warning_no_user_fonts_text);
        for (String str : dirsImportFonts) {
            this.warningUserFonts.append("\n");
            this.warningUserFonts.append("-");
            this.warningUserFonts.append(str);
        }
        this.warningUserFonts.setVisibility(0);
    }

    public void setReferenceToText(textSelector textselector) {
        this.referenceToText = textselector;
    }
}
