package rikka.storageisolation.core;

/** Result returned by a provider-independent path policy. */
public final class PolicyDecision {
    public enum Outcome {
        ALLOW,
        BLOCK,
        REDIRECT
    }

    public final Outcome outcome;
    public final String originalPath;
    public final String rewrittenPath;
    public final String reportPath;
    public final int eventFlags;

    private PolicyDecision(
            Outcome outcome,
            String originalPath,
            String rewrittenPath,
            String reportPath,
            int eventFlags) {
        this.outcome = outcome;
        this.originalPath = originalPath;
        this.rewrittenPath = rewrittenPath;
        this.reportPath = reportPath;
        this.eventFlags = eventFlags;
    }

    public static PolicyDecision allow(String path) {
        return new PolicyDecision(
                Outcome.ALLOW, path, path, path, BridgeProtocol.EVENT_ALLOWED);
    }

    public static PolicyDecision block(String path) {
        return new PolicyDecision(
                Outcome.BLOCK, path, null, path, BridgeProtocol.EVENT_BLOCKED);
    }

    public static PolicyDecision redirect(String oldPath, String newPath) {
        return redirect(
                oldPath,
                newPath,
                oldPath + "\n" + newPath,
                BridgeProtocol.EVENT_REDIRECTED);
    }

    public static PolicyDecision redirect(
            String oldPath, String newPath, String reportPath, int eventFlags) {
        return new PolicyDecision(
                Outcome.REDIRECT, oldPath, newPath, reportPath, eventFlags);
    }
}
