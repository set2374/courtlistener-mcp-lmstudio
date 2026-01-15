# CourtListener MCP Server for LMStudio

A ready-to-use configuration for running the CourtListener MCP server with LMStudio, providing AI-powered legal research capabilities across 3,352 U.S. courts.

## Features

- **14 Legal Research Tools** for case law, citations, and PACER dockets
- **57 Resources** including court listings and jurisdiction mappings
- **Pre-configured** for LMStudio with mcp-remote proxy
- **Perplexity MCP** included for web search capabilities

## Prerequisites

- [Node.js](https://nodejs.org/) v18+ installed
- [LMStudio](https://lmstudio.ai/) installed
- [CourtListener API Key](https://www.courtlistener.com/api/) (free)

## Quick Setup

### 1. Install the CourtListener MCP package globally

```bash
npm install -g @khizar-anjum/courtlistener-mcp
```

### 2. Install mcp-remote proxy

```bash
npm install -g mcp-remote
```

### 3. Copy the LMStudio configuration

Copy `mcp.json` to your LMStudio config directory:

- **Windows:** `%USERPROFILE%\.lmstudio\mcp.json`
- **macOS:** `~/.lmstudio/mcp.json`
- **Linux:** `~/.lmstudio/mcp.json`

### 4. Update API Keys

Edit the `mcp.json` file and replace:
- `YOUR_COURTLISTENER_API_KEY` with your CourtListener API key
- `YOUR_PERPLEXITY_API_KEY` with your Perplexity API key (optional)

### 5. Start the CourtListener server

**Windows:**
```cmd
start-courtlistener-mcp.bat
```

**macOS/Linux:**
```bash
./start-courtlistener-mcp.sh
```

Or manually:
```bash
export COURTLISTENER_API_KEY=your_api_key
node "$(npm root -g)/@khizar-anjum/courtlistener-mcp/.smithery/index.cjs"
```

### 6. Launch LMStudio

The MCP tools will be available once LMStudio connects to the running server.

## Available Tools

### Core Legal Research
| Tool | Description |
|------|-------------|
| `search_cases_by_problem` | Natural language case search |
| `get_case_details` | Full opinion text retrieval |
| `find_similar_precedents` | Find cases with similar reasoning |
| `analyze_case_outcomes` | Outcome pattern analysis |
| `get_judge_analysis` | Judge ruling patterns |
| `validate_citations` | Citation verification |
| `get_procedural_requirements` | Filing requirements lookup |
| `track_legal_trends` | Case law trend analysis |

### PACER/Docket Tools
| Tool | Description |
|------|-------------|
| `search_pacer_dockets` | Federal docket search |
| `search_parties_attorneys` | Attorney representation patterns |
| `track_case_status` | Case monitoring |
| `get_docket_entries` | Detailed filing timeline (Premium) |
| `analyze_case_timeline` | Case progression analysis (Premium) |
| `get_case_documents` | Document text extraction (Premium) |

## Jurisdiction Options

| Input | Description |
|-------|-------------|
| `"all"` | Search all 3,352 courts |
| `"federal"` | All federal courts |
| `"state"` | All state courts |
| `"california"` | State-specific courts |
| `"scotus"` | Supreme Court |
| `"ca9,nysd"` | Multiple specific courts |

## File Structure

```
courtlistener-mcp-lmstudio/
├── README.md                    # This file
├── mcp.json                     # LMStudio MCP configuration
├── mcp.json.example             # Template with placeholder keys
├── start-courtlistener-mcp.bat  # Windows startup script
├── start-courtlistener-mcp.sh   # macOS/Linux startup script
└── .gitignore                   # Git ignore file
```

## Troubleshooting

### Server won't start
- Ensure Node.js v18+ is installed: `node --version`
- Check if port 8181 is available: `netstat -an | grep 8181`

### LMStudio can't connect
- Verify the server is running (should show "MCP server started successfully on port 8181")
- Check that mcp-remote is installed: `npx mcp-remote --version`

### API rate limits
- **Authenticated:** 5,000 requests/hour
- **Unauthenticated:** 100 requests/day

## Credits

- [CourtListener](https://www.courtlistener.com/) - Open legal database by Free Law Project
- [@khizar-anjum/courtlistener-mcp](https://github.com/khizar-anjum/courtlistener-mcp) - MCP server implementation
- [mcp-remote](https://www.npmjs.com/package/mcp-remote) - HTTP to stdio proxy

## License

MIT
