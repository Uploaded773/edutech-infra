from http.server import BaseHTTPRequestHandler, HTTPServer
from datetime import datetime, timezone
import json
class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        size=int(self.headers.get('Content-Length',0))
        if size > 1048576:
            self.send_error(413);return
        payload=json.loads(self.rfile.read(size))
        with open('/var/log/edutech-alerts.log','a') as f:
            f.write(json.dumps({'received':datetime.now(timezone.utc).isoformat(),'payload':payload})+'\n')
        self.send_response(200);self.end_headers();self.wfile.write(b'OK')
HTTPServer(('172.30.0.1',9099),Handler).serve_forever()
