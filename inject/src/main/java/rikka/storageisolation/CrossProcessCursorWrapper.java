package rikka.storageisolation;

import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.database.CursorWindow;
import android.database.CursorWrapper;

public class CrossProcessCursorWrapper extends CursorWrapper implements CrossProcessCursor {
    public final CrossProcessCursor delegate;

    public CrossProcessCursorWrapper(Cursor cursor) {
        super(cursor);
        this.delegate = (CrossProcessCursor) cursor;
    }

    @Override // android.database.CrossProcessCursor
    public final void fillWindow(int position, CursorWindow window) {
        this.delegate.fillWindow(position, window);
    }

    @Override // android.database.CrossProcessCursor
    public final CursorWindow getWindow() {
        return this.delegate.getWindow();
    }

    @Override // android.database.CrossProcessCursor
    public final boolean onMove(int oldPosition, int newPosition) {
        return this.delegate.onMove(oldPosition, newPosition);
    }
}
