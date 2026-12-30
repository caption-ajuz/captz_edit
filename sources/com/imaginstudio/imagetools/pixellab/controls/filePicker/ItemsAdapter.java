package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import com.imaginstudio.imagetools.pixellab.R;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class ItemsAdapter extends RecyclerView.Adapter<ItemHolder> {
    private ItemHolder.OnItemClickListener itemClickListener;
    private List<Item> items = new ArrayList();
    private final FileChooserDialog parent;

    ItemsAdapter(ItemHolder.OnItemClickListener onItemClickListener, FileChooserDialog fileChooserDialog) {
        this.itemClickListener = onItemClickListener;
        this.parent = fileChooserDialog;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(ItemHolder itemHolder, int i) {
        Item item = this.items.get(i);
        itemHolder.bind(item, item.isCheckable() && this.parent.shouldCheckItem(item));
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public ItemHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ItemHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.filepicker_list_item, viewGroup, false), this.itemClickListener);
    }

    void setItems(List<Item> list) {
        this.items = list;
        notifyDataSetChanged();
    }
}
