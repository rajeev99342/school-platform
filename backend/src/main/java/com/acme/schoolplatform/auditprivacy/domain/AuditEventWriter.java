package com.acme.schoolplatform.auditprivacy.domain;

/** Port: appends an audit row in the caller's transaction. The table is append-only. */
public interface AuditEventWriter {

    void append(AuditEvent event);
}
