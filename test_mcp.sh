#!/bin/bash

# Give server time to start
sleep 3

# Initialize request
echo '{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2024-11-05", "capabilities": {}, "clientInfo": {"name": "test-client", "version": "1.0.0"}}}'
sleep 1

# Initialized notification
echo '{"jsonrpc": "2.0", "method": "notifications/initialized"}'
sleep 1

# Call getHello tool
echo '{"jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": {}}'
sleep 1
