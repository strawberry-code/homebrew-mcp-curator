cask "mcp-curator" do
  version "0.0.4"
  sha256 "cc0288b1a1fcd09bbfe47ef14bc5c4ffd22610f3dbe2d0574b2db84e080c74cc"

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
