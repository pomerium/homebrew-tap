cask "pomerium-desktop" do
  version "0.34.2"
  sha256 "d1e1f1131426cce340942e6a91cc6ac625af8342378d87ffe1cef644aa217aca"

  url "https://github.com/pomerium/desktop-client/releases/download/v0.34.2/Pomerium-Desktop-0.34.2-arm64.dmg"
  name "Pomerium Desktop"
  desc ""
  homepage "https://www.pomerium.com"

  depends_on arch: :arm64

  app "Pomerium Desktop.app"
end
