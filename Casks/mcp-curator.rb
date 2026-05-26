cask "mcp-curator" do
  version "0.1.0"
  sha256 "1b50b5fd4a92af3774ad3fa54631caf9512597fb4d96e4bc8da4b66035566f81"

  url "https://github.com/strawberry-code/mcp-curator/releases/download/v#{version}/MCP.Curator_#{version}_aarch64.dmg"
  name "MCP Curator"
  desc "Native desktop app to manage MCP configurations for Claude Code"
  homepage "https://github.com/strawberry-code/mcp-curator"

  app "MCP Curator.app"
end
