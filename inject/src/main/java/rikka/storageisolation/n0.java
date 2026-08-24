package rikka.storageisolation;

/** Recovered synthetic callback for media-provider operation reports. */
public final class n0 implements d1.d {
    public final int a;
    public final String b;
    public final String c;
    public final String d;

    public n0(String callingPackage, String path, String operation, int variant) {
        this.a = variant;
        this.b = callingPackage;
        this.c = path;
        this.d = operation;
    }

    @Override
    public void a(i0 service) throws android.os.RemoteException {
        switch (this.a) {
            case 0:
                service.c(this.b, this.c, this.d, 0);
                return;
            case 1:
                service.c(this.b, this.c, this.d, 8);
                return;
            case 2:
                service.c(this.b, this.c, this.d, 0);
                return;
            default:
                service.c(this.b, this.c, this.d, 8);
        }
    }
}
