package com.imaginstudio.imagetools.pixellab.font;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.AssetManager;
import android.graphics.Typeface;
import android.os.Environment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Filterable;
import android.widget.ImageButton;
import android.widget.TextView;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.PinnedSectionListView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.TinyDB;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
class fontListAdapter extends ArrayAdapter<fontItem> implements PinnedSectionListView.PinnedSectionListAdapter, Filterable {
    private int adapter_section;
    private final List<fontItem> allBuiltInItems = new ArrayList();
    private boolean builtInHasActualItems = false;
    OnContentChangeListener changeListener;
    private final Set<String> expandedCategories = new HashSet();
    boolean hasActualItems;
    private AdapterCallback mAdapterCallback;

    interface AdapterCallback {
        void onFontClicked(String str);
    }

    public interface OnContentChangeListener {
        void contentInvalidated();
    }

    public fontListAdapter(Context context, int i, AdapterCallback adapterCallback, OnContentChangeListener onContentChangeListener) {
        super(context, i);
        this.hasActualItems = false;
        this.mAdapterCallback = adapterCallback;
        this.changeListener = onContentChangeListener;
    }

    static ArrayList<String> getDirsImportFonts(Context context) {
        TinyDB tinyDB = new TinyDB(context);
        ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
        if (list.size() != 0) {
            return list;
        }
        putDefaultCustomFontDirs(context);
        return tinyDB.getList(fontFragment.USER_FONT_DIRS);
    }

    static void putDefaultCustomFontDirs(Context context) {
        TinyDB tinyDB = new TinyDB(context);
        ArrayList<String> arrayList = new ArrayList<>();
        arrayList.add(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath());
        arrayList.add(appDefault.mainFontDir);
        tinyDB.putList(fontFragment.USER_FONT_DIRS, arrayList, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeSection(final fontItem fontitem) {
        new AlertDialog.Builder(getContext()).setMessage(getContext().getString(R.string.confirm_removal) + fontitem.category_name).setTitle(R.string.confirm_operation).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontListAdapter.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                TinyDB tinyDB = new TinyDB(fontListAdapter.this.getContext());
                ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
                list.remove(fontitem.category_name);
                tinyDB.putList(fontFragment.USER_FONT_DIRS, list, true);
                fontListAdapter.this.changeListener.contentInvalidated();
            }
        }).show();
    }

    @Override // android.widget.ArrayAdapter
    public void clear() {
        super.clear();
        this.hasActualItems = false;
    }

    void generateContentFor(int i) {
        int i2;
        int i3;
        String string;
        if (i == 1) {
            this.adapter_section = 1;
            for (String str : getDirsImportFonts(getContext())) {
                File file = new File(str);
                if (!file.exists()) {
                    file.mkdirs();
                }
                File[] fileArrListFiles = file.listFiles();
                fontItem fontitem = new fontItem(1, str, null, null, true);
                fontitem.listPosition = 0;
                fontitem.sectionPosition = 0;
                if (fileArrListFiles != null) {
                    boolean z = false;
                    int i4 = 1;
                    for (File file2 : fileArrListFiles) {
                        String fileExtension = commonFuncs.getFileExtension(file2);
                        String fileNameNoExtension = commonFuncs.getFileNameNoExtension(file2);
                        if (fileNameNoExtension.length() > 0 && fileExtension.length() > 0 && (fileExtension.equals("ttf") || fileExtension.equals("otf"))) {
                            fontItem fontitem2 = new fontItem(0, null, fileNameNoExtension, file2.getPath(), true);
                            fontitem2.sectionPosition = 0;
                            fontitem2.listPosition = i4;
                            i4++;
                            if (!z) {
                                add(fontitem);
                                z = true;
                            }
                            add(fontitem2);
                            this.hasActualItems = true;
                        }
                    }
                }
            }
            return;
        }
        if (i != 0) {
            if (i == 2) {
                this.adapter_section = 2;
                TinyDB tinyDB = new TinyDB(getContext());
                ArrayList<String> list = tinyDB.getList(fontFragment.LAST_USED_FONT);
                ArrayList<String> list2 = tinyDB.getList(fontFragment.LAST_USED_USER_FONT);
                if (list.isEmpty()) {
                    i2 = 0;
                } else {
                    i2 = 0;
                    for (String str2 : list) {
                        String strSubstring = str2.substring(str2.lastIndexOf("/") + 1, str2.lastIndexOf("."));
                        if (strSubstring.startsWith("{")) {
                            if (strSubstring.contains("{a}-")) {
                                string = getContext().getString(R.string.sample_arabic);
                            } else if (strSubstring.contains("{t}-")) {
                                string = getContext().getString(R.string.sample_tamil);
                            } else {
                                if (strSubstring.contains("{u}-")) {
                                    strSubstring = getContext().getString(R.string.sample_urdu);
                                }
                                string = strSubstring;
                                fontItem fontitem3 = new fontItem(0, null, string, str2, false);
                                fontitem3.sectionPosition = 0;
                                fontitem3.listPosition = i2;
                                add(fontitem3);
                                this.hasActualItems = true;
                                i2++;
                            }
                            fontItem fontitem4 = new fontItem(0, null, string, str2, false);
                            fontitem4.sectionPosition = 0;
                            fontitem4.listPosition = i2;
                            add(fontitem4);
                            this.hasActualItems = true;
                            i2++;
                        }
                        string = strSubstring;
                        fontItem fontitem5 = new fontItem(0, null, string, str2, false);
                        fontitem5.sectionPosition = 0;
                        fontitem5.listPosition = i2;
                        add(fontitem5);
                        this.hasActualItems = true;
                        i2++;
                    }
                }
                if (list2.isEmpty()) {
                    i3 = 1;
                } else {
                    fontItem fontitem6 = new fontItem(1, getContext().getString(R.string.title_section3), null, null, false);
                    fontitem6.listPosition = i2;
                    i3 = 1;
                    fontitem6.sectionPosition = 1;
                    add(fontitem6);
                    i2++;
                }
                for (String str3 : list2) {
                    fontItem fontitem7 = new fontItem(0, null, str3.substring(str3.lastIndexOf("/") + i3, str3.lastIndexOf(".")), str3, false);
                    fontitem7.sectionPosition = 1;
                    fontitem7.listPosition = i2;
                    add(fontitem7);
                    this.hasActualItems = true;
                    i2++;
                    i3 = 1;
                }
                return;
            }
            return;
        }
        this.adapter_section = 0;
        this.allBuiltInItems.clear();
        this.expandedCategories.clear();
        this.builtInHasActualItems = false;
        AssetManager assets = getContext().getAssets();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(assets.open("fonts/list")));
            String[] strArrSplit = null;
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                } else {
                    strArrSplit = line.split(";");
                }
            }
            bufferedReader.close();
            if (strArrSplit != null) {
                int length = strArrSplit.length;
                int i5 = 0;
                int i6 = 0;
                int i7 = 0;
                while (i7 < length) {
                    String str4 = strArrSplit[i7];
                    String str5 = "fonts/" + str4;
                    String[] list3 = assets.list(str5);
                    AssetManager assetManager = assets;
                    fontItem fontitem8 = new fontItem(1, str4, null, null, false);
                    int i8 = i5 + 1;
                    fontitem8.listPosition = i5;
                    fontitem8.sectionPosition = i6;
                    this.allBuiltInItems.add(fontitem8);
                    int length2 = list3.length;
                    int i9 = 0;
                    while (i9 < length2) {
                        int i10 = length2;
                        String str6 = list3[i9];
                        String[] strArr = list3;
                        String[] strArr2 = strArrSplit;
                        String strSubstring2 = str6.substring(0, str6.lastIndexOf("."));
                        if (strSubstring2.startsWith("{")) {
                            if (strSubstring2.contains("{a}-")) {
                                strSubstring2 = getContext().getString(R.string.sample_arabic);
                            } else if (strSubstring2.contains("{t}-")) {
                                strSubstring2 = getContext().getString(R.string.sample_tamil);
                            } else if (strSubstring2.contains("{u}-")) {
                                strSubstring2 = getContext().getString(R.string.sample_urdu);
                            }
                        }
                        fontItem fontitem9 = new fontItem(0, null, strSubstring2, str5 + "/" + str6, false);
                        fontitem9.sectionPosition = i6;
                        int i11 = i8 + 1;
                        fontitem9.listPosition = i8;
                        this.allBuiltInItems.add(fontitem9);
                        this.builtInHasActualItems = true;
                        i9++;
                        i8 = i11;
                        length2 = i10;
                        list3 = strArr;
                        strArrSplit = strArr2;
                    }
                    i6++;
                    i7++;
                    assets = assetManager;
                    i5 = i8;
                }
            }
            rebuildBuiltInList();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void rebuildBuiltInList() {
        super.clear();
        this.hasActualItems = this.builtInHasActualItems;
        String currentCategory = null;
        int visiblePos = 0;
        for (fontItem item : this.allBuiltInItems) {
            if (item.type == 1) {
                currentCategory = item.category_name;
                item.listPosition = visiblePos++;
                add(item);
            } else if (currentCategory != null && this.expandedCategories.contains(currentCategory)) {
                item.listPosition = visiblePos++;
                add(item);
            }
        }
        notifyDataSetChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleCategory(String categoryName) {
        if (categoryName == null) {
            return;
        }
        if (this.expandedCategories.contains(categoryName)) {
            this.expandedCategories.remove(categoryName);
        } else {
            this.expandedCategories.add(categoryName);
        }
        rebuildBuiltInList();
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getItemViewType(int i) {
        return getItem(i).type;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        final fontItem item = getItem(i);
        if (view == null) {
            if (item.type == 1) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.font_item_section, viewGroup, false);
            } else if (item.type == 0) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.font_item, viewGroup, false);
            }
        }
        if (item.type == 1) {
            ((TextView) view.findViewById(R.id.section_title)).setText(item.category_name);
            View viewFindViewById = view.findViewById(R.id.deleteSection);
            if (!item.deletable || item.category_name.equals(appDefault.mainFontDir)) {
                viewFindViewById.setVisibility(8);
            } else {
                viewFindViewById.setVisibility(0);
                viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontListAdapter.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        fontListAdapter.this.removeSection(item);
                    }
                });
            }
            TextView arrowView = (TextView) view.findViewById(R.id.section_arrow);
            if (arrowView != null) {
                if (this.adapter_section == 0) {
                    arrowView.setVisibility(0);
                    arrowView.setText(this.expandedCategories.contains(item.category_name) ? "\u25be" : "\u25b8");
                } else {
                    arrowView.setVisibility(8);
                }
            }
            if (this.adapter_section == 0) {
                view.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View view2) {
                        fontListAdapter.this.toggleCategory(item.category_name);
                    }
                });
            } else {
                view.setOnClickListener(null);
                view.setClickable(false);
            }
        } else if (item.type == 0) {
            TextView textView = (TextView) view.findViewById(R.id.tvName);
            textView.setSingleLine(true);
            textView.setText(item.font_name);
            try {
                try {
                    textView.setTypeface(Typeface.createFromAsset(getContext().getAssets(), item.font_path));
                } catch (Exception unused) {
                }
            } catch (Exception unused2) {
                textView.setTypeface(Typeface.createFromFile(item.font_path));
            }
            if (item.deletable) {
                ImageButton imageButton = (ImageButton) view.findViewById(R.id.delete_item);
                imageButton.setVisibility(0);
                imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontListAdapter.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        AlertDialog.Builder builder = new AlertDialog.Builder(fontListAdapter.this.getContext());
                        builder.setTitle(fontListAdapter.this.getContext().getString(R.string.operation_confirmation));
                        builder.setMessage(R.string.question_delete_font);
                        builder.setPositiveButton(R.string.delete_font, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontListAdapter.2.1
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i2) {
                                if (!Boolean.valueOf(new File(item.font_path).delete()).booleanValue()) {
                                    Toast.makeText(fontListAdapter.this.getContext(), R.string.font_delete_fail, 0).show();
                                    return;
                                }
                                Toast.makeText(fontListAdapter.this.getContext(), R.string.font_deleted, 0).show();
                                fontListAdapter.this.remove(item);
                                fontListAdapter.this.notifyDataSetChanged();
                            }
                        });
                        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
                        builder.show();
                    }
                });
            }
            view.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontListAdapter.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (fontListAdapter.this.adapter_section == 0 || fontListAdapter.this.adapter_section == 1) {
                        TinyDB tinyDB = new TinyDB(fontListAdapter.this.getContext());
                        int i2 = fontListAdapter.this.adapter_section;
                        String str = fontFragment.LAST_USED_FONT;
                        ArrayList<String> list = tinyDB.getList(i2 == 0 ? fontFragment.LAST_USED_FONT : fontFragment.LAST_USED_USER_FONT);
                        list.remove(item.font_path);
                        list.add(0, item.font_path);
                        while (list.size() > 10) {
                            list.remove(list.size() - 1);
                        }
                        if (fontListAdapter.this.adapter_section != 0) {
                            str = fontFragment.LAST_USED_USER_FONT;
                        }
                        tinyDB.putList(str, list);
                    }
                    if (fontListAdapter.this.mAdapterCallback != null) {
                        fontListAdapter.this.mAdapterCallback.onFontClicked(item.font_path);
                    }
                }
            });
        }
        return view;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getViewTypeCount() {
        return 2;
    }

    @Override // com.imaginstudio.imagetools.pixellab.PinnedSectionListView.PinnedSectionListAdapter
    public boolean isItemViewTypePinned(int i) {
        return i == 1;
    }

    protected void onSectionAdded(fontItem fontitem, int i) {
    }

    protected void prepareSections(int i) {
    }
}
