cask "freebuff-desktop" do
  version "0.0.212"
  sha256 "58cab353b2dd8cdbd4d4c2fa55339e307c9008807d5a72d257014b84cd6eb6dd"

  url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-desktop-v#{version}/Freebuff-#{version}-mac-arm64.dmg"
  name "Freebuff"
  desc "Free AI coding assistant desktop app"
  homepage "https://freebuff.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Freebuff.app"
end
