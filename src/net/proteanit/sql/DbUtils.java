package net.proteanit.sql;

import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.Vector;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableModel;

/**
 * Minimal drop-in replacement for the rs2xml.jar DbUtils class
 * (rs2xml is not published on Maven Central). Converts a JDBC ResultSet
 * into a Swing TableModel for display in a JTable.
 */
public class DbUtils {

    public static TableModel resultSetToTableModel(ResultSet rs) {
        try {
            ResultSetMetaData meta = rs.getMetaData();
            int cols = meta.getColumnCount();
            Vector<String> names = new Vector<>();
            for (int i = 1; i <= cols; i++) {
                names.add(meta.getColumnLabel(i));
            }
            Vector<Vector<Object>> rows = new Vector<>();
            while (rs.next()) {
                Vector<Object> row = new Vector<>();
                for (int i = 1; i <= cols; i++) {
                    row.add(rs.getObject(i));
                }
                rows.add(row);
            }
            return new DefaultTableModel(rows, names) {
                @Override
                public boolean isCellEditable(int r, int c) {
                    return false;
                }
            };
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
}
