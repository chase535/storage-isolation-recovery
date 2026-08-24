package rikka.storageisolation;

/** Recovered synthetic callback for exported media-provider paths. */
public final class o0 implements d1.d {
    public final String a;
    public final String b;
    public final String c;
    public final String d;
    public final String e;

    public o0(String callingPackage, String prefix, String directory,
              String displayName, String operation) {
        this.a = callingPackage;
        this.b = prefix;
        this.c = directory;
        this.d = displayName;
        this.e = operation;
    }

    @Override
    public void a(i0 service) throws android.os.RemoteException {
        String path = this.b + "\n" + this.c + "/" + this.d;
        service.c(this.a, path, this.e, 64);
    }
}
