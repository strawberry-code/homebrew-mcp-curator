cask "mcp-curator" do
  version "0.0.3"
  sha256 "8a57a805fc53dfafd60b4e86aad41ba504498105d3354271a7a29c392cf82b5a"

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
