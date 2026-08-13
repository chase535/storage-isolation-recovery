package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.app.IActivityManager;
import android.app.IApplicationThread;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class a extends IActivityManager.Stub implements g0<IActivityManager> {
    public static final HashSet c = h1.a(IActivityManager.Stub.class, a.class);
    public final IActivityManager a;
    public final b b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public a(IActivityManager iActivityManager, b bVar) {
        this.a = iActivityManager;
        this.b = bVar;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return c.contains(Integer.valueOf(i));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final void publishContentProviders(IApplicationThread iApplicationThread, List<ContentProviderHolder> list) {
        b bVar = this.b;
        bVar.getClass();
        ArrayList arrayList = new ArrayList(list);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ContentProviderHolder contentProviderHolder = (ContentProviderHolder) it.next();
            m0 m0Var = m0.b;
            Object[] objArr = {contentProviderHolder.info.authority};
            m0Var.getClass();
            m0.a("publishContentProvider: %s", objArr);
            bVar.a(contentProviderHolder);
        }
        this.a.publishContentProviders(iApplicationThread, arrayList);
    }
}
