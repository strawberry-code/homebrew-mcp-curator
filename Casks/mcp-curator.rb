cask "mcp-curator" do
  version "0.0.2"
  sha256 "7b72d139fa1c9e04ee8bc18788292c239313159a8eee6116fb02f9b65f0756be"

  url "https://github.com/strawberry-code/mcp-curator/releases/download/v#{version}/MCP-Curator-v#{version}-apple-silicon.dmg"
  name "MCP Curator"
  desc "Native desktop app to manage MCP configurations for Claude Code"
  homepage "https://github.com/strawberry-code/mcp-curator"

  # Bypass Gatekeeper (app non firmata)
  app "MCP Curator.app", target: "MCP Curator.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MCP Curator.app"],
                   sudo: false
  end
end
