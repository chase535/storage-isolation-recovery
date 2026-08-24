package rikka.storageisolation;

/** Recovered synthetic callback for media-provider operation reports. */
public final class MediaOperationEventReporter implements ConfigServiceClient.ServiceConsumer {
    public final int reportVariant;
    public final String callingPackage;
    public final String path;
    public final String operation;

    public MediaOperationEventReporter(
            String callingPackage, String path, String operation, int reportVariant) {
        this.reportVariant = reportVariant;
        this.callingPackage = callingPackage;
        this.path = path;
        this.operation = operation;
    }

    @Override
    public void accept(CoreService service) throws android.os.RemoteException {
        switch (this.reportVariant) {
            case 0:
                service.reportEvent(this.callingPackage, this.path, this.operation, 0);
                return;
            case 1:
                service.reportEvent(this.callingPackage, this.path, this.operation, 8);
                return;
            case 2:
                service.reportEvent(this.callingPackage, this.path, this.operation, 0);
                return;
            default:
                service.reportEvent(this.callingPackage, this.path, this.operation, 8);
        }
    }
}
