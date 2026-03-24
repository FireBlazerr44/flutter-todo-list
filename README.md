# Flutter Todo List App with MCP Setup

## Project Overview
A simple todo list application built with Flutter, featuring:
- Add new todos
- Mark todos as complete (with strikethrough effect)
- Delete todos
- Clean Material Design 3 interface

## Running the App

```bash
cd /Users/biagioemanuele/Downloads/work\ experience/mobileapp/todo_list
flutter run
```

## MCP (Model Context Protocol) Setup

This project includes an MCP configuration to connect to the Dart/Flutter MCP server, enabling AI assistants to help with your Dart/Flutter development.

### What's Included
- **OpenCode configuration**: `opencode.json` - Enables AI assistance with Dart/Flutter tools
- **Dart MCP Server**: Built-in to Dart SDK 3.9+, provides tools for:
  - Analyzing code for errors and warnings
  - Running tests
  - Managing packages
  - Searching pub.dev
  - And more!

### MCP Tools Available
Once connected, the AI can help you:
- `dart-analyze` - Find and fix code issues
- `dart-test` - Run tests
- `pub-search` - Find packages on pub.dev
- `dart-fix` - Apply automated fixes
- And many more development tools

### How It Works
The `opencode.json` file configures OpenCode (or compatible MCP clients) to:
1. Launch the Dart MCP server as a local process
2. Use stdio (standard input/output) for communication
3. Access Dart/Flutter development tools

### Testing MCP Connection
To verify your MCP setup is working:

```bash
# Check Dart version (need 3.9+)
dart --version

# Test MCP server
dart mcp-server --help

# Should show the Dart MCP server usage information
```

### Using MCP with OpenCode
When you run OpenCode in this directory:
```bash
opencode
```

OpenCode will automatically:
1. Read the `opencode.json` configuration
2. Start the Dart MCP server
3. Connect to it
4. Use its tools to help with your Flutter/Dart code

### Available MCP Server Options
The Dart MCP server supports these options:
- `--dart-sdk` - Path to Dart SDK (auto-detected by default)
- `--flutter-sdk` - Path to Flutter SDK (auto-detected by default)
- `--force-roots-fallback` - Force fallback behavior for roots (recommended for Cursor)
- `--log-file` - Log MCP protocol traffic to a file
- `--exclude-tool` - Exclude specific tools
- `--tools` - Choose tool set: `all` (default) or `dart` (pure Dart projects)

## Project Structure
```
todo_list/
├── lib/
│   └── main.dart          # Main app code
├── test/
│   └── widget_test.dart   # Widget tests
├── pubspec.yaml           # Dependencies
└── opencode.json          # MCP configuration
```

## Development Tips
- Use hot reload: Press `r` in the Flutter terminal
- Run analysis: `flutter analyze`
- Run tests: `flutter test`
- Get package info: `flutter pub`

## Resources
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart MCP Server Guide](https://docs.flutter.dev/ai/mcp-server)
- [Model Context Protocol](https://modelcontextprotocol.io/)
