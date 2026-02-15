# Dotfiles

Personal development environment configuration files for macOS.

## 🚀 Quick Start

```bash
# Clone this repository
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# Run installation script
cd ~/dotfiles
./scripts/install.sh
```

## 📦 What's Included

### Claude Code MCP Servers
Located in `claude-code/mcp_settings.json`

**Installed MCPs:**
- **google-cloud** - Manage Google Cloud Platform resources
- **github** - Interact with GitHub repositories and issues
- **git** - Version control operations
- **docker** - Container and image management
- **postgres** - PostgreSQL database operations
- **memory** - Persistent context across sessions
- **sequential-thinking** - Enhanced reasoning for complex tasks
- **filesystem** - File system operations
- **brave-search** - Web search capabilities

### SSH Configuration
Located in `ssh/config.example`

**Features:**
- Google Cloud VM access via IAP tunnel
- Optimized keepalive settings for stable connections
- Connection retry and timeout configurations
- Compression and QoS optimization

## ⚙️ Configuration

### Claude Code MCP Setup

1. After installation, edit `~/.claude-code/mcp_settings.json` with your credentials:

```bash
# Required API Keys/Tokens
- GITHUB_PERSONAL_ACCESS_TOKEN: Create at https://github.com/settings/tokens
- GOOGLE_CLOUD_PROJECT: Your GCP project ID
- POSTGRES_CONNECTION_STRING: Your database connection string
- BRAVE_API_KEY: Get from https://brave.com/search/api/

```

2. Restart Claude Code to load MCP servers

### SSH Configuration

1. Copy the example config:
```bash
cp ~/dotfiles/ssh/config.example ~/.ssh/config
```

2. Customize with your:
   - Server IP addresses
   - Usernames
   - SSH key paths
   - GCP project/zone information

## 🔧 MCP Servers Details

### Google Cloud MCP
Manage GCP resources directly from Claude Code:
- Start/stop VM instances
- View logs and metrics
- Manage firewall rules
- Monitor instance status

### GitHub MCP
GitHub operations without leaving your workflow:
- Create and manage repositories
- Handle issues and pull requests
- Review code and comments
- Manage workflows

### Docker MCP
Container management:
- List and manage containers
- Build and run images
- View logs and stats
- Network and volume management

### Git MCP
Version control operations:
- Commit and push changes
- Branch management
- View history and diffs
- Merge and rebase

### PostgreSQL MCP
Database operations:
- Run queries
- View schema information
- Manage tables and data
- Database migrations

## 🔐 Security Notes

- **Never commit sensitive data**: API keys, tokens, and passwords are placeholders
- **Use environment variables**: For sensitive configuration
- **SSH keys**: Keep private keys out of version control (see `.gitignore`)
- **Review before pushing**: Always check for leaked credentials

## 📝 Customization

### Adding New MCP Servers

Edit `claude-code/mcp_settings.json`:

```json
{
  "mcpServers": {
    "your-mcp-name": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-your-mcp"
      ],
      "env": {
        "YOUR_ENV_VAR": "your-value"
      }
    }
  }
}
```

### Updating on Multiple Machines

1. Make changes on one machine
2. Commit and push:
```bash
cd ~/dotfiles
git add .
git commit -m "Update configuration"
git push
```

3. Pull on other machines:
```bash
cd ~/dotfiles
git pull
./scripts/install.sh
```

## 🐛 Troubleshooting

### MCP Server Not Loading
- Check `~/.claude-code/mcp_settings.json` exists
- Verify JSON syntax is valid
- Ensure API keys are set correctly
- Restart Claude Code

### SSH Connection Issues
- Verify `~/.ssh/config` syntax
- Check SSH key permissions: `chmod 600 ~/.ssh/id_*`
- Test connection: `ssh -v your-host`
- Review logs with `LogLevel VERBOSE`

### Installation Script Errors
- Ensure script is executable: `chmod +x scripts/install.sh`
- Run with bash: `bash scripts/install.sh`
- Check file paths in script

## 🤝 Contributing

Feel free to fork and customize for your own use. If you add useful MCP configurations or SSH patterns, consider sharing them!

## 📄 License

MIT License - Feel free to use and modify as needed.

## 🔗 Useful Links

- [Claude Code Documentation](https://docs.anthropic.com/claude/docs)
- [MCP Servers List](https://github.com/modelcontextprotocol/servers)
- [SSH Config Guide](https://www.ssh.com/academy/ssh/config)
- [Google Cloud IAP](https://cloud.google.com/iap/docs/using-tcp-forwarding)
