#!/usr/bin/env python3
import time
import socket
import sys
import os

HOST = "sqlserver"   # service name or container hostname
PORT = 1433          # SQL Server port
TIMEOUT = 60         # seconds to wait before giving up

def wait_for(host, port, timeout):
    start = time.time()
    while True:
        try:
            with socket.create_connection((host, port), timeout=2):
                print(f"✅ Successfully connected to {host}:{port}")
                return True
        except (OSError, ConnectionRefusedError):
            if time.time() - start > timeout:
                print(f"❌ Timeout after {timeout} seconds waiting for {host}:{port}")
                return False
            print(f"⏳ Waiting for {host}:{port}...")
            time.sleep(2)

if __name__ == "__main__":
    if wait_for(HOST, PORT, TIMEOUT):
        # Handle commands passed after `--`
        args = sys.argv[1:]
        if args and args[0] == "--":
            args = args[1:]  # remove the `--`

        cmd = " ".join(args)
        if cmd:
            print(f"▶️ Running command: {cmd}")
            sys.exit(os.system(cmd))
    else:
        sys.exit(1)