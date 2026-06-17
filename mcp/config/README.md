# Cấu hình AutoCAD MCP

## Yêu cầu

- **File IPC backend**: Windows 10/11 + AutoCAD LT 2024+
- **ezdxf backend**: Linux/macOS/WSL (headless DXF generation)

## Cài đặt

```bash
git clone https://github.com/puran-water/autocad-mcp.git mcp/autocad-mcp
cd mcp/autocad-mcp
uv sync
```

## Cấu hình MCP Client

### Claude Desktop (Windows)

Dùng `claude-desktop.json` — copy vào `%APPDATA%\Claude\claude_desktop_config.json`

### Claude Code (WSL)

```json
{
  "mcpServers": {
    "autocad-mcp": {
      "type": "stdio",
      "command": "cmd.exe",
      "args": ["/d", "/s", "/c", "cd /d C:\\path\\to\\autocad-mcp && .venv\\Scripts\\python.exe -m autocad_mcp"],
      "env": { "AUTOCAD_MCP_BACKEND": "auto" }
    }
  }
}
```

## Kiểm tra

```json
system(operation="status")
```
