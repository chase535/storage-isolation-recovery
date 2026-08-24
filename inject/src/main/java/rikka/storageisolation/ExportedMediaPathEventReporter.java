package rikka.storageisolation;

/** Recovered synthetic callback for exported media-provider paths. */
public final class ExportedMediaPathEventReporter implements ConfigServiceClient.ServiceConsumer {
    public final String callingPackage;
    public final String volumePrefix;
    public final String relativeDirectory;
    public final String displayName;
    public final String operation;

    public ExportedMediaPathEventReporter(
            String callingPackage,
            String volumePrefix,
            String relativeDirectory,
            String displayName,
            String operation) {
        this.callingPackage = callingPackage;
        this.volumePrefix = volumePrefix;
        this.relativeDirectory = relativeDirectory;
        this.displayName = displayName;
        this.operation = operation;
    }

    @Override
    public void accept(CoreService service) throws android.os.RemoteException {
        String path = this.volumePrefix + "\n" + this.relativeDirectory + "/" + this.displayName;
        service.reportEvent(this.callingPackage, path, this.operation, 64);
    }
}
