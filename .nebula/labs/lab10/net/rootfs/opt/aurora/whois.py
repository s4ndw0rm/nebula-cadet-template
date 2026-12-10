#!/usr/bin/env python3
"""Domain registry of the Mars Colony (port 43)."""
import socketserver

RECORDS = {
    "cdn-sync.mars": """Domain Name: CDN-SYNC.MARS
Registry Domain ID: MRS-0004471
Registrar: Red Dust Registry
Creation Date: 2387-02-08T23:14:09Z
Updated Date: 2387-03-20T03:30:51Z
Registrant Name: REDACTED FOR PRIVACY
Registrant Organization: Privacy Shield Services (Olympus Mons)
Registrant Email: Please query the registrar for the contact
Name Server: NS1.CDN-SYNC.MARS
Status: active
""",
    "nebula.mars": """Domain Name: NEBULA.MARS
Registry Domain ID: MRS-0000112
Registrar: Red Dust Registry
Creation Date: 2361-06-01T09:00:00Z
Registrant Organization: Nebula Interstellar Cargo
Registrant Email: hostmaster@aurora.nebula
Name Server: NS1.AURORA.NEBULA
Status: active
""",
}


class Whois(socketserver.StreamRequestHandler):
    def handle(self):
        query = self.rfile.readline(256).decode(errors="ignore").strip().lower()
        record = RECORDS.get(query, f"No match for \"{query.upper()}\".\n")
        self.wfile.write(("% Mars Colony domain registry\n% whois.mars\n\n" + record).encode())


socketserver.ThreadingTCPServer.allow_reuse_address = True
socketserver.ThreadingTCPServer(("0.0.0.0", 43), Whois).serve_forever()
