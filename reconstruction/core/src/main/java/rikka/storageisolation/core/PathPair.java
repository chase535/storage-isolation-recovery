package rikka.storageisolation.core;

import java.util.Objects;

/** A source/destination pair used by mount and observer rules. */
public final class PathPair {
    public final String first;
    public final String second;

    public PathPair(String first, String second) {
        this.first = first;
        this.second = second;
    }

    @Override
    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PathPair)) {
            return false;
        }
        PathPair pair = (PathPair) other;
        return Objects.equals(first, pair.first)
                && Objects.equals(second, pair.second);
    }

    @Override
    public int hashCode() {
        return Objects.hash(first, second);
    }

    @Override
    public String toString() {
        return "PathPair{" + first + " -> " + second + '}';
    }
}

