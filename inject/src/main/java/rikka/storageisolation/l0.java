package rikka.storageisolation;

import java.util.Iterator;
import java.util.NoSuchElementException;

public abstract class l0<T> implements Iterator<T> {
    public int a;
    public int b;
    public boolean c;

    public l0(int i) {
        this.a = i;
    }

    public abstract T a(int i);

    public abstract void b(int i);

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.b < this.a;
    }

    @Override // java.util.Iterator
    public final T next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        T tA = a(this.b);
        this.b++;
        this.c = true;
        return tA;
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.c) {
            throw new IllegalStateException();
        }
        int i = this.b - 1;
        this.b = i;
        b(i);
        this.a--;
        this.c = false;
    }
}
