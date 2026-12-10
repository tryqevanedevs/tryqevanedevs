"""Deterministic local JSON-RPC fixture; never represents a live chain."""
import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

H = lambda c: "0x" + c * 64
BLOCK = {
    "number": "0x2a", "timestamp": hex(1700000000),
    "hash": H("a"), "stateRoot": H("b"), "receiptsRoot": H("c"),
    "transactions": [H("d"), H("e")], "gasUsed": "0x64", "gasLimit": "0xc8"
}

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
    def do_POST(self):
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 4096:
                raise ValueError("Invalid request size")
            request = json.loads(self.rfile.read(size))
            method, params = request.get("method"), request.get("params")
            response = {"jsonrpc":"2.0", "id":request.get("id")}
            if method == "eth_chainId":
                response["result"] = "0x1"
            elif method == "eth_getBlockByNumber" and params == ["0x2a", False]:
                response["result"] = BLOCK
            else:
                response["error"] = {"code":-32601,"message":"Unsupported fixture request"}
            body = json.dumps(response).encode()
            self.send_response(200)
            self.send_header("Content-Type","application/json")
            self.send_header("Content-Length",str(len(body)))
            self.end_headers()
            self.wfile.write(body)
        except (ValueError, TypeError, AttributeError):
            self.send_error(400)

if __name__ == "__main__":
    ThreadingHTTPServer((os.environ.get("QEVANE_FIXTURE_HOST","127.0.0.1"),18781),Handler).serve_forever()
