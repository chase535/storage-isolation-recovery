package rikka.storageisolation;

/** Recovered synthetic callback for media-provider path decisions. */
public final class p0 implements d1.d {
    public final int a;
    public final String b;
    public final String c;
    public final String d;
    public final String e;

    public p0(String callingPackage, String prefix, String path,
              String operation, int variant) {
        this.a = variant;
        this.b = callingPackage;
        this.c = prefix;
        this.d = path;
        this.e = operation;
    }

    @Override
    public void a(i0 service) throws android.os.RemoteException {
        if (this.a == 0) {
            service.c(this.b, this.c + "\n" + this.d, this.e, 64);
            return;
        }
        service.c(this.b, this.c != null ? this.c : this.d, this.e, 0);
    }
}
