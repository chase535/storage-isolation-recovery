package rikka.storageisolation;

/** Recovered synthetic callback for download-provider insertion reports. */
public final class DownloadInsertEventReporter implements ConfigServiceClient.ServiceConsumer {
    public final int reportVariant;
    public final String callingPackage;
    public final String path;

    public DownloadInsertEventReporter(
            String callingPackage, String path, int reportVariant) {
        this.reportVariant = reportVariant;
        this.callingPackage = callingPackage;
        this.path = path;
    }

    @Override
    public void accept(CoreService service) throws android.os.RemoteException {
        switch (this.reportVariant) {
            case 0:
            default:
                service.reportEvent(this.callingPackage, this.path, "download_insert", 0);
        }
    }
}
