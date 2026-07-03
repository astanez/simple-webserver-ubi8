from http.server import SimpleHTTPRequestHandler, HTTPServer

class MyHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-type", "text/html")
        self.end_headers()
        html = """
        <html>
        <head><title>UBI8 App on OpenShift</title></head>
        <body style="font-family: Arial, sans-serif; text-align: center; margin-top: 50px;">
            <h1 style="color: #E64A19;">Hello from Red Hat UBI8!</h1>
            <p>Your application is successfully running inside an OpenShift cluster.</p>
        </body>
        </html>
        """
        self.wfile.write(bytes(html, "utf8"))

if __name__ == "__main__":
    server_address = ('', 8080)
    httpd = HTTPServer(server_address, MyHandler)
    print("Server running on port 8080...")
    httpd.serve_forever()
