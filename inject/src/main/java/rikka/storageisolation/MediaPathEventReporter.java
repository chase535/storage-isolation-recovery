package rikka.storageisolation;

/** Recovered synthetic callback for media-provider path decisions. */
public final class MediaPathEventReporter implements ConfigServiceClient.ServiceConsumer {
    public final int reportVariant;
    public final String callingPackage;
    public final String pathPrefix;
    public final String path;
    public final String operation;

    public MediaPathEventReporter(String callingPackage, String pathPrefix, String path,
              String operation, int reportVariant) {
        this.reportVariant = reportVariant;
        this.callingPackage = callingPackage;
        this.pathPrefix = pathPrefix;
        this.path = path;
        this.operation = operation;
    }

    @Override
    public void accept(CoreService service) throws android.os.RemoteException {
        if (this.reportVariant == 0) {
            service.reportEvent(this.callingPackage, this.pathPrefix + "\n" + this.path,
                    this.operation, 64);
            return;
        }
        service.reportEvent(this.callingPackage,
                this.pathPrefix != null ? this.pathPrefix : this.path, this.operation, 0);
    }
}
