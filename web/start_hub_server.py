#!/usr/bin/env python3
import http.server
import socketserver
import os
import webbrowser
import threading
import time

# Change to the correct directory
os.chdir('/Users/henryoh/Documents/wordsoftruth-kjv/TheologyAutoYT/web')

PORT = 8081

class CustomHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        super().end_headers()

def open_browser():
    time.sleep(2)  # Wait for server to start
    webbrowser.open(f'http://localhost:{PORT}/master_hub.html')

# Get local IP address
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.connect(("8.8.8.8", 80))
LOCAL_IP = s.getsockname()[0]
s.close()

print(f'🎯 Master Project Hub Server Starting...')
print(f'📁 Serving from: {os.getcwd()}')
print(f'🌐 Server running at:')
print(f'   MacBook: http://localhost:{PORT}/master_hub.html')
print(f'   iPhone: http://{LOCAL_IP}:{PORT}/master_hub.html')
print(f'🛑 Press Ctrl+C to stop the server')
print()

# Start browser in background
browser_thread = threading.Thread(target=open_browser)
browser_thread.daemon = True
browser_thread.start()

try:
    with socketserver.TCPServer(('', PORT), CustomHTTPRequestHandler) as httpd:
        print(f'✅ Master Project Hub running at http://localhost:{PORT}')
        httpd.serve_forever()
except KeyboardInterrupt:
    print(f'\n🛑 Server stopped')
except OSError as e:
    if e.errno == 48:  # Address already in use
        print(f'❌ Port {PORT} is already in use. Please try a different port.')
    else:
        print(f'❌ Error starting server: {e}')
