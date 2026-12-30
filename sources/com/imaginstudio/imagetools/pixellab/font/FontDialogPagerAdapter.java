package com.imaginstudio.imagetools.pixellab.font;

import android.content.Context;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;

/* JADX INFO: loaded from: classes.dex */
public class FontDialogPagerAdapter extends FragmentPagerAdapter {
    private Context context;
    private final textSelector refToText;

    FontDialogPagerAdapter(FragmentManager fragmentManager, Context context, textSelector textselector) {
        super(fragmentManager);
        this.context = context;
        this.refToText = textselector;
    }

    @Override // android.support.v4.view.PagerAdapter
    public int getCount() {
        return 3;
    }

    @Override // android.support.v4.app.FragmentPagerAdapter
    public Fragment getItem(int i) {
        return fontFragment.newInstance(i, this.refToText);
    }

    @Override // android.support.v4.view.PagerAdapter
    public CharSequence getPageTitle(int i) {
        if (i == 0) {
            return this.context.getString(R.string.title_section1);
        }
        if (i != 1) {
            return i != 2 ? "null" : this.context.getString(R.string.recent);
        }
        return this.context.getString(R.string.title_section3);
    }
}
