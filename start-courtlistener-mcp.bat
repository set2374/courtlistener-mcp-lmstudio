@echo off
REM CourtListener MCP Server Startup Script for Windows
REM
REM Before running, set your API key:
REM   set COURTLISTENER_API_KEY=your_api_key_here
REM
REM Or edit this file and replace YOUR_API_KEY below

if "%COURTLISTENER_API_KEY%"=="" (
    set COURTLISTENER_API_KEY=YOUR_API_KEY
)

echo Starting CourtListener MCP Server...
echo API Key: %COURTLISTENER_API_KEY:~0,10%...
echo.

for /f "tokens=*" %%i in ('npm root -g') do set NPM_GLOBAL=%%i
node "%NPM_GLOBAL%\@khizar-anjum\courtlistener-mcp\.smithery\index.cjs"
