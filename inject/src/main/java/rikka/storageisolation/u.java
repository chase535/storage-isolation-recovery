package rikka.storageisolation;

/** Recovered synthetic callback for download-provider insertion reports. */
public final class u implements d1.d {
    public final int a;
    public final String b;
    public final String c;

    public u(String callingPackage, String path, int variant) {
        this.a = variant;
        this.b = callingPackage;
        this.c = path;
    }

    @Override
    public void a(i0 service) throws android.os.RemoteException {
        switch (this.a) {
            case 0:
            default:
                service.c(this.b, this.c, "download_insert", 0);
        }
    }
}
