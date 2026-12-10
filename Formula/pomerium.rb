class Pomerium < Formula
  desc "Identity Aware Proxy"
  homepage "https://www.pomerium.com"
  version "0.34.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/pomerium/pomerium/releases/download/v0.34.3/pomerium-darwin-arm64.tar.gz"
    sha256 "22dbe635a0ac9916b7c92bec1177aed84c604d49db65f996f3543f6a3285d638"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.3/pomerium-linux-arm64.tar.gz"
      sha256 "4bf846f75525ab8813190699f4486d3dfbb1df7546d1f3cc63631671f57fb3a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.3/pomerium-linux-amd64.tar.gz"
      sha256 "7bc370fc0898b398ebc213c54af5b09cfecb9cc74d98d31b4b9063ccbb63274a"
    end
  end

  def install
    bin.install "pomerium"
  end
end
