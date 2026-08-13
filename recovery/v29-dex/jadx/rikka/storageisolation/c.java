package rikka.storageisolation;

import java.lang.reflect.Array;
import java.util.AbstractSet;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class c<K, V> extends x0<K, V> implements Map<K, V> {
    public c<K, V>.a h;
    public c<K, V>.C0000c i;
    public c<K, V>.e j;

    public final class a extends AbstractSet<Map.Entry<K, V>> {
        public a() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public final Iterator<Map.Entry<K, V>> iterator() {
            return new d();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return c.this.c;
        }
    }

    public final class b extends l0<K> {
        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        public b() {
            super(c.this.c);
        }

        @Override // rikka.storageisolation.l0
        public final K a(int i) {
            return c.this.h(i);
        }

        @Override // rikka.storageisolation.l0
        public final void b(int i) {
            c.this.i(i);
        }
    }

    public final class d implements Iterator<Map.Entry<K, V>>, Map.Entry<K, V> {
        public int a;
        public int b = -1;
        public boolean c;

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        public d() {
            this.a = c.this.c - 1;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Map.Entry
        public final boolean equals(Object obj) {
            if (!this.c) {
                throw new IllegalStateException("This container does not support retaining Map.Entry objects");
            }
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            Object key = entry.getKey();
            int i = this.b;
            c cVar = c.this;
            K kH = cVar.h(i);
            if (!(key == kH || (key != null && key.equals(kH)))) {
                return false;
            }
            Object value = entry.getValue();
            V vJ = cVar.j(this.b);
            return value == vJ || (value != null && value.equals(vJ));
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Map.Entry
        public final K getKey() {
            if (this.c) {
                return c.this.h(this.b);
            }
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Map.Entry
        public final V getValue() {
            if (this.c) {
                return c.this.j(this.b);
            }
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.b < this.a;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Map.Entry
        public final int hashCode() {
            if (!this.c) {
                throw new IllegalStateException("This container does not support retaining Map.Entry objects");
            }
            int i = this.b;
            c cVar = c.this;
            K kH = cVar.h(i);
            V vJ = cVar.j(this.b);
            return (kH == null ? 0 : kH.hashCode()) ^ (vJ != null ? vJ.hashCode() : 0);
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Iterator
        public final Object next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            this.b++;
            this.c = true;
            return this;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Iterator
        public final void remove() {
            if (!this.c) {
                throw new IllegalStateException();
            }
            c.this.i(this.b);
            this.b--;
            this.a--;
            this.c = false;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Map.Entry
        public final V setValue(V v) {
            if (!this.c) {
                throw new IllegalStateException("This container does not support retaining Map.Entry objects");
            }
            int i = (this.b << 1) + 1;
            Object[] objArr = c.this.b;
            V v2 = (V) objArr[i];
            objArr[i] = v;
            return v2;
        }

        public final String toString() {
            return getKey() + "=" + getValue();
        }
    }

    public final class f extends l0<V> {
        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        public f() {
            super(c.this.c);
        }

        @Override // rikka.storageisolation.l0
        public final V a(int i) {
            return c.this.j(i);
        }

        @Override // rikka.storageisolation.l0
        public final void b(int i) {
            c.this.i(i);
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        c<K, V>.a aVar = this.h;
        if (aVar != null) {
            return aVar;
        }
        c<K, V>.a aVar2 = new a();
        this.h = aVar2;
        return aVar2;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public final <T> T[] k(T[] tArr, int i) {
        int i2 = this.c;
        if (tArr.length < i2) {
            tArr = (T[]) ((Object[]) Array.newInstance(tArr.getClass().getComponentType(), i2));
        }
        for (int i3 = 0; i3 < i2; i3++) {
            tArr[i3] = this.b[(i3 << 1) + i];
        }
        if (tArr.length > i2) {
            tArr[i2] = null;
        }
        return tArr;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.util.Map
    public final Set<K> keySet() {
        c<K, V>.C0000c c0000c = this.i;
        if (c0000c != null) {
            return c0000c;
        }
        c<K, V>.C0000c c0000c2 = new C0000c();
        this.i = c0000c2;
        return c0000c2;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.util.Map
    public final void putAll(Map<? extends K, ? extends V> map) {
        int size = map.size() + this.c;
        int i = this.c;
        int[] iArr = this.a;
        if (iArr.length < size) {
            Object[] objArr = this.b;
            a(size);
            if (this.c > 0) {
                System.arraycopy(iArr, 0, this.a, 0, i);
                System.arraycopy(objArr, 0, this.b, 0, i << 1);
            }
            x0.c(iArr, objArr, i);
        }
        if (this.c != i) {
            throw new ConcurrentModificationException();
        }
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            put(entry.getKey(), entry.getValue());
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.util.Map
    public final Collection<V> values() {
        c<K, V>.e eVar = this.j;
        if (eVar != null) {
            return eVar;
        }
        c<K, V>.e eVar2 = new e();
        this.j = eVar2;
        return eVar2;
    }

    /* renamed from: rikka.storageisolation.c$c, reason: collision with other inner class name */
    public final class C0000c implements Set<K> {
        public C0000c() {
        }

        @Override // java.util.Set, java.util.Collection
        public final boolean add(K k) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public final boolean addAll(Collection<? extends K> collection) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public final void clear() {
            c.this.clear();
        }

        @Override // java.util.Set, java.util.Collection
        public final boolean contains(Object obj) {
            return c.this.containsKey(obj);
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final boolean containsAll(Collection<?> collection) {
            c cVar = c.this;
            cVar.getClass();
            Iterator<?> it = collection.iterator();
            while (it.hasNext()) {
                if (!cVar.containsKey(it.next())) {
                    return false;
                }
            }
            return true;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof Set) {
                Set set = (Set) obj;
                try {
                    if (size() == set.size()) {
                        if (containsAll(set)) {
                            return true;
                        }
                    }
                } catch (ClassCastException | NullPointerException unused) {
                }
            }
            return false;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final int hashCode() {
            c cVar = c.this;
            int iHashCode = 0;
            for (int i = cVar.c - 1; i >= 0; i--) {
                K kH = cVar.h(i);
                iHashCode += kH == null ? 0 : kH.hashCode();
            }
            return iHashCode;
        }

        @Override // java.util.Set, java.util.Collection
        public final boolean isEmpty() {
            return c.this.isEmpty();
        }

        @Override // java.util.Set, java.util.Collection, java.lang.Iterable
        public final Iterator<K> iterator() {
            return new b();
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final boolean remove(Object obj) {
            c cVar = c.this;
            int iE = cVar.e(obj);
            if (iE < 0) {
                return false;
            }
            cVar.i(iE);
            return true;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final boolean removeAll(Collection<?> collection) {
            c cVar = c.this;
            int i = cVar.c;
            Iterator<?> it = collection.iterator();
            while (it.hasNext()) {
                cVar.remove(it.next());
            }
            return i != cVar.c;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final boolean retainAll(Collection<?> collection) {
            c cVar = c.this;
            int i = cVar.c;
            for (int i2 = i - 1; i2 >= 0; i2--) {
                if (!collection.contains(cVar.h(i2))) {
                    cVar.i(i2);
                }
            }
            return i != cVar.c;
        }

        @Override // java.util.Set, java.util.Collection
        public final int size() {
            return c.this.c;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Set, java.util.Collection
        public final Object[] toArray() {
            c cVar = c.this;
            int i = cVar.c;
            Object[] objArr = new Object[i];
            for (int i2 = 0; i2 < i; i2++) {
                objArr[i2] = cVar.h(i2);
            }
            return objArr;
        }

        @Override // java.util.Set, java.util.Collection
        public final <T> T[] toArray(T[] tArr) {
            return (T[]) c.this.k(tArr, 0);
        }
    }

    public final class e implements Collection<V> {
        public e() {
        }

        @Override // java.util.Collection
        public final boolean add(V v) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.Collection
        public final boolean addAll(Collection<? extends V> collection) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.Collection
        public final void clear() {
            c.this.clear();
        }

        @Override // java.util.Collection
        public final boolean contains(Object obj) {
            return c.this.g(obj) >= 0;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Collection
        public final boolean containsAll(Collection<?> collection) {
            Iterator<?> it = collection.iterator();
            while (it.hasNext()) {
                if (!contains(it.next())) {
                    return false;
                }
            }
            return true;
        }

        @Override // java.util.Collection
        public final boolean isEmpty() {
            return c.this.isEmpty();
        }

        @Override // java.util.Collection, java.lang.Iterable
        public final Iterator<V> iterator() {
            return new f();
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Collection
        public final boolean remove(Object obj) {
            c cVar = c.this;
            int iG = cVar.g(obj);
            if (iG < 0) {
                return false;
            }
            cVar.i(iG);
            return true;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Collection
        public final boolean removeAll(Collection<?> collection) {
            c cVar = c.this;
            int i = cVar.c;
            int i2 = 0;
            boolean z = false;
            while (i2 < i) {
                if (collection.contains(cVar.j(i2))) {
                    cVar.i(i2);
                    i2--;
                    i--;
                    z = true;
                }
                i2++;
            }
            return z;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Collection
        public final boolean retainAll(Collection<?> collection) {
            c cVar = c.this;
            int i = cVar.c;
            int i2 = 0;
            boolean z = false;
            while (i2 < i) {
                if (!collection.contains(cVar.j(i2))) {
                    cVar.i(i2);
                    i2--;
                    i--;
                    z = true;
                }
                i2++;
            }
            return z;
        }

        @Override // java.util.Collection
        public final int size() {
            return c.this.c;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.util.Collection
        public final Object[] toArray() {
            c cVar = c.this;
            int i = cVar.c;
            Object[] objArr = new Object[i];
            for (int i2 = 0; i2 < i; i2++) {
                objArr[i2] = cVar.j(i2);
            }
            return objArr;
        }

        @Override // java.util.Collection
        public final <T> T[] toArray(T[] tArr) {
            return (T[]) c.this.k(tArr, 1);
        }
    }
}
