#!/bin/bash
# CourtListener MCP Server Startup Script for macOS/Linux
#
# Before running, set your API key:
#   export COURTLISTENER_API_KEY=your_api_key_here
#
# Or edit this file and replace YOUR_API_KEY below

if [ -z "$COURTLISTENER_API_KEY" ]; then
    export COURTLISTENER_API_KEY="YOUR_API_KEY"
fi

echo "Starting CourtListener MCP Server..."
echo "API Key: ${COURTLISTENER_API_KEY:0:10}..."
echo

NPM_GLOBAL=$(npm root -g)
node "$NPM_GLOBAL/@khizar-anjum/courtlistener-mcp/.smithery/index.cjs"
