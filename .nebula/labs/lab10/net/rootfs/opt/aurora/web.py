#!/usr/bin/env python3
"""Small web server for the Level 3 machines."""
import functools
import http.server
import sys

port, root, name = int(sys.argv[1]), sys.argv[2], sys.argv[3]
extra = sys.argv[4:]          # optional "Header: value" lines


class Handler(http.server.SimpleHTTPRequestHandler):
    def version_string(self):
        return name

    def end_headers(self):
        for line in extra:
            key, _, value = line.partition(":")
            self.send_header(key.strip(), value.strip())
        super().end_headers()

    def list_directory(self, path):
        self.send_error(404, "Not Found")
        return None

    def log_message(self, *args):
        pass


http.server.ThreadingHTTPServer(("0.0.0.0", port), functools.partial(Handler, directory=root)).serve_forever()
