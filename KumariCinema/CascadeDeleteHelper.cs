using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.Common;

namespace KumariCinema
{
    public static class CascadeDeleteHelper
    {
        // Legacy method kept for other callers
        public static void Execute(string[] statements, string paramName, decimal id)
        {
            var cs = ConfigurationManager.ConnectionStrings["ConnectionString"];
            var factory = DbProviderFactories.GetFactory(cs.ProviderName);
            string bindName = paramName.TrimStart(':');

            using (var conn = factory.CreateConnection())
            {
                conn.ConnectionString = cs.ConnectionString;
                conn.Open();
                using (var txn = conn.BeginTransaction())
                {
                    try
                    {
                        foreach (var sql in statements)
                        {
                            using (var cmd = conn.CreateCommand())
                            {
                                cmd.Transaction = txn;
                                cmd.CommandText = sql;
                                var p = cmd.CreateParameter();
                                p.ParameterName = bindName;
                                p.Value = id;
                                cmd.Parameters.Add(p);
                                cmd.ExecuteNonQuery();
                            }
                        }
                        txn.Commit();
                    }
                    catch
                    {
                        txn.Rollback();
                        throw;
                    }
                }
            }
        }

        /// <summary>
        /// Deletes a single row and ALL its FK descendants by querying Oracle's
        /// data dictionary (USER_CONSTRAINTS / USER_CONS_COLUMNS) at runtime.
        /// No hardcoded table names are needed - every child table is discovered automatically.
        /// </summary>
        public static void ExecuteCascade(string tableName, string pkColumnName, decimal id)
        {
            var cs = ConfigurationManager.ConnectionStrings["ConnectionString"];
            var factory = DbProviderFactories.GetFactory(cs.ProviderName);

            using (var conn = factory.CreateConnection())
            {
                conn.ConnectionString = cs.ConnectionString;
                conn.Open();
                using (var txn = conn.BeginTransaction())
                {
                    try
                    {
                        DeleteCascade(conn, txn, tableName.ToUpper(), pkColumnName.ToUpper(), id);
                        txn.Commit();
                    }
                    catch
                    {
                        txn.Rollback();
                        throw;
                    }
                }
            }
        }

        // ── recursive core ────────────────────────────────────────────────────

        private static void DeleteCascade(DbConnection conn, DbTransaction txn,
                                          string tableName, string pkCol, decimal id)
        {
            // 1. Discover every table that has a FK pointing at this table
            foreach (var child in FindChildFKs(conn, txn, tableName))
            {
                if (string.IsNullOrEmpty(child.PKCol)) continue;

                // 2. Collect PKs of child rows that reference the current row
                var childIds = SelectChildIds(conn, txn, child.Table, child.FKCol, child.PKCol, id);

                // 3. Recurse: delete their descendants before we delete them
                foreach (var childId in childIds)
                {
                    DeleteCascade(conn, txn, child.Table, child.PKCol, childId);
                }
            }

            // 4. All descendants removed - safe to delete this row
            RunDelete(conn, txn, tableName, pkCol, id);
        }

        // ── data-dictionary helpers ───────────────────────────────────────────

        private static List<ChildRef> FindChildFKs(DbConnection conn, DbTransaction txn, string tableName)
        {
            var results = new List<ChildRef>();
            using (var cmd = conn.CreateCommand())
            {
                cmd.Transaction = txn;
                // Returns every (child_table, fk_column, child_pk_column) where child_table
                // has a FK constraint referencing `tableName`.
                cmd.CommandText = @"
SELECT DISTINCT
    c.table_name  AS child_table,
    cc.column_name AS fk_col,
    (SELECT cc2.column_name
       FROM user_constraints  pk2
       JOIN user_cons_columns cc2 ON cc2.constraint_name = pk2.constraint_name
      WHERE pk2.table_name      = c.table_name
        AND pk2.constraint_type = 'P'
        AND rownum = 1)         AS pk_col
FROM user_constraints  p
JOIN user_constraints  c  ON c.r_constraint_name  = p.constraint_name
JOIN user_cons_columns cc ON cc.constraint_name   = c.constraint_name
WHERE p.table_name       = :TBL
  AND p.constraint_type IN ('P','U')
  AND c.constraint_type  = 'R'";

                var param = cmd.CreateParameter();
                param.ParameterName = "TBL";
                param.Value = tableName;
                cmd.Parameters.Add(param);

                using (var r = cmd.ExecuteReader())
                {
                    while (r.Read())
                    {
                        results.Add(new ChildRef
                        {
                            Table = r.GetString(0),
                            FKCol = r.GetString(1),
                            PKCol = r.IsDBNull(2) ? null : r.GetString(2)
                        });
                    }
                }
            }
            return results;
        }

        private static List<decimal> SelectChildIds(DbConnection conn, DbTransaction txn,
            string childTable, string fkCol, string pkCol, decimal parentId)
        {
            var ids = new List<decimal>();
            using (var cmd = conn.CreateCommand())
            {
                cmd.Transaction = txn;
                cmd.CommandText = string.Format(
                    "SELECT \"{0}\" FROM \"{1}\" WHERE \"{2}\" = :PID", pkCol, childTable, fkCol);
                var p = cmd.CreateParameter();
                p.ParameterName = "PID";
                p.Value = parentId;
                cmd.Parameters.Add(p);
                using (var r = cmd.ExecuteReader())
                {
                    while (r.Read())
                    {
                        if (!r.IsDBNull(0))
                            ids.Add(Convert.ToDecimal(r.GetValue(0)));
                    }
                }
            }
            return ids;
        }

        private static void RunDelete(DbConnection conn, DbTransaction txn,
            string tableName, string colName, decimal value)
        {
            using (var cmd = conn.CreateCommand())
            {
                cmd.Transaction = txn;
                cmd.CommandText = string.Format(
                    "DELETE FROM \"{0}\" WHERE \"{1}\" = :VAL", tableName, colName);
                var p = cmd.CreateParameter();
                p.ParameterName = "VAL";
                p.Value = value;
                cmd.Parameters.Add(p);
                cmd.ExecuteNonQuery();
            }
        }

        private class ChildRef
        {
            public string Table { get; set; }
            public string FKCol  { get; set; }
            public string PKCol  { get; set; }
        }
    }
}