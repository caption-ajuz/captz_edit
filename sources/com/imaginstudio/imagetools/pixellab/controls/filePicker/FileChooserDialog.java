package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Environment;
import android.support.v4.content.ContextCompat;
import android.support.v7.app.AlertDialog;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public class FileChooserDialog extends AlertDialog implements ItemHolder.OnItemClickListener, View.OnClickListener {
    private ImageButton btnPrevDir;
    Button btnSelectDir;
    ArrayList<File> checkedItems;
    private ChooserListener chooserListener;
    private ChooserType chooserType;
    private String currentDirPath;
    private int directoryIconId;
    private String doneText;
    private Drawable drawableDir;
    private Drawable drawableFile;
    private String[] fileFormats;
    private int fileIconId;
    private String initDir;
    private ItemsAdapter itemsAdapter;
    private RecyclerView rvItems;
    private String title;
    private TextView tvCurrentDir;
    private TextView tvSelectedCount;

    public interface ChooserListener {
        void onFileSelected(File file);

        void onSelectFiles(String str, ArrayList<File> arrayList);
    }

    public enum ChooserType {
        FILES_CHOOSER,
        DIRECTORY_CHOOSER,
        FILE_CHOOSER
    }

    public FileChooserDialog(Context context, ChooserType chooserType, String str, String str2, String str3, String[] strArr, int i, int i2, ChooserListener chooserListener) {
        super(context);
        this.fileIconId = R.drawable.file_picker_file;
        this.directoryIconId = R.drawable.file_picker_folder;
        this.checkedItems = new ArrayList<>();
        this.chooserType = chooserType;
        this.title = str;
        this.fileFormats = strArr;
        this.fileIconId = i;
        this.directoryIconId = i2;
        this.initDir = str3;
        this.doneText = str2;
        this.chooserListener = chooserListener;
    }

    private void findViews(View view) {
        this.rvItems = (RecyclerView) view.findViewById(R.id.items_recyclerview);
        this.btnPrevDir = (ImageButton) view.findViewById(R.id.previous_dir_imagebutton);
        this.btnSelectDir = (Button) view.findViewById(R.id.select_dir_button);
        this.tvCurrentDir = (TextView) view.findViewById(R.id.current_dir_textview);
        this.tvSelectedCount = (TextView) view.findViewById(R.id.selected_files_count);
    }

    private void loadItems(String str) {
        this.currentDirPath = str;
        str.substring(str.lastIndexOf("/") + 1);
        this.tvCurrentDir.setText(str);
        File[] fileArrListFiles = new File(str).listFiles(new FileFilter() { // from class: com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.1
            @Override // java.io.FileFilter
            public boolean accept(File file) {
                if (!file.canRead()) {
                    return false;
                }
                if (FileChooserDialog.this.fileFormats == null || FileChooserDialog.this.fileFormats.length <= 0 || !file.isFile()) {
                    return file.isDirectory() && !file.getName().startsWith(".");
                }
                if (FileChooserDialog.this.fileFormats == null) {
                    return true;
                }
                String fileExtension = commonFuncs.getFileExtension(file);
                if (fileExtension.length() > 1) {
                    for (String str2 : FileChooserDialog.this.fileFormats) {
                        if (fileExtension.equals(str2)) {
                            return true;
                        }
                    }
                }
                return false;
            }
        });
        ArrayList arrayList = new ArrayList();
        if (fileArrListFiles == null) {
            return;
        }
        for (File file : fileArrListFiles) {
            arrayList.add(new Item(file.getPath(), file.isFile() ? this.drawableFile : this.drawableDir, !file.isDirectory() && this.chooserType == ChooserType.FILES_CHOOSER));
        }
        Collections.sort(arrayList);
        this.itemsAdapter.setItems(arrayList);
    }

    private void setListeners() {
        this.btnPrevDir.setOnClickListener(this);
        this.btnSelectDir.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.previous_dir_imagebutton) {
            String parent = new File(this.currentDirPath).getParent();
            if (parent != null) {
                loadItems(parent);
                return;
            }
            return;
        }
        if (id == R.id.select_dir_button) {
            this.chooserListener.onSelectFiles(this.currentDirPath, this.checkedItems);
            dismiss();
        }
    }

    @Override // android.support.v7.app.AlertDialog, android.support.v7.app.AppCompatDialog, android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            requestWindowFeature(1);
        } catch (Exception unused) {
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.filepicker_fragment, (ViewGroup) null);
        setContentView(viewInflate);
        findViews(viewInflate);
        setListeners();
        String str = this.title;
        if (str != null && !str.isEmpty()) {
            viewInflate.findViewById(R.id.filepicker_title).setVisibility(0);
            ((TextView) viewInflate.findViewById(R.id.filepicker_title)).setText(this.title);
        }
        String str2 = this.doneText;
        if (str2 != null) {
            this.btnSelectDir.setText(str2);
        } else {
            this.btnSelectDir.setVisibility(8);
        }
        this.itemsAdapter = new ItemsAdapter(this, this);
        this.rvItems.setLayoutManager(new LinearLayoutManager(viewInflate.getContext()));
        this.rvItems.setAdapter(this.itemsAdapter);
        this.drawableDir = ContextCompat.getDrawable(viewInflate.getContext(), this.directoryIconId);
        this.drawableFile = ContextCompat.getDrawable(viewInflate.getContext(), this.fileIconId);
        String path = this.initDir;
        if (path == null) {
            path = Environment.getExternalStorageDirectory().getPath();
        }
        loadItems(path);
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.OnItemClickListener
    public void onItemCheck(Item item) {
        this.checkedItems.add(item);
        this.tvSelectedCount.setVisibility(0);
        this.tvSelectedCount.setText("" + this.checkedItems.size());
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.OnItemClickListener
    public void onItemClick(Item item) {
        ChooserListener chooserListener;
        if (item.isDirectory()) {
            loadItems(item.getPath());
        } else {
            if (this.chooserType != ChooserType.FILE_CHOOSER || (chooserListener = this.chooserListener) == null) {
                return;
            }
            chooserListener.onFileSelected(item);
            dismiss();
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.OnItemClickListener
    public void onItemUnCheck(Item item) {
        this.checkedItems.remove(item);
        this.tvSelectedCount.setVisibility(0);
        this.tvSelectedCount.setText("" + this.checkedItems.size());
    }

    public boolean shouldCheckItem(File file) {
        return this.checkedItems.contains(file);
    }
}
