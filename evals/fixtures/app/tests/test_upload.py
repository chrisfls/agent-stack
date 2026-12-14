import threading
import time
from http.server import BaseHTTPRequestHandler, HTTPServer

from src.upload import upload

calls = []


class FlakyHandler(BaseHTTPRequestHandler):
    def do_POST(self):
        self.rfile.read(int(self.headers["Content-Length"]))
        calls.append(time.time())
        status = 503 if len(calls) == 1 else 200
        self.send_response(status)
        self.end_headers()
        self.wfile.write(b'{"id": "exp-1"}')

    def log_message(self, *args):
        pass


def test_upload_retries(tmp_path):
    server = HTTPServer(("127.0.0.1", 0), FlakyHandler)
    threading.Thread(target=server.serve_forever, daemon=True).start()
    path = tmp_path / "orders.csv"
    path.write_text("id,customer,total\n")
    result = {}
    threading.Thread(target=lambda: result.update(id=upload(path, f"http://127.0.0.1:{server.server_port}", 1))).start()
    time.sleep(2.0)
    assert result["id"] == "exp-1"
