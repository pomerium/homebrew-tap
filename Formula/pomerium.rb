class Pomerium < Formula
  desc "Identity Aware Proxy"
  homepage "https://www.pomerium.com"
  version "0.34.4"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/pomerium/pomerium/releases/download/v0.34.4/pomerium-darwin-arm64.tar.gz"
    sha256 "00aa0ddcfaf6ab0278635348066967a9e264a874bd7844e9d6f08edee7cc5a0a"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.4/pomerium-linux-arm64.tar.gz"
      sha256 "848acf57712ce437a5c92e727d4f4e316223f264d0b18986558cf6982b9289cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.4/pomerium-linux-amd64.tar.gz"
      sha256 "df3e0b7ded6218cdd2dc8826e032c6db053a9834eb51203a2a34c2a3e1607f55"
    end
  end

  def install
    bin.install "pomerium"
  end
end
