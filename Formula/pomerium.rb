class Pomerium < Formula
  desc "Identity Aware Proxy"
  homepage "https://www.pomerium.com"
  version "0.34.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/pomerium/pomerium/releases/download/v0.34.2/pomerium-darwin-arm64.tar.gz"
    sha256 "79e3b2d24d82f75917284fe0cbef9a75ad5a09ba7431cdeedf861e5dfc7e87c8"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.2/pomerium-linux-arm64.tar.gz"
      sha256 "621c4f9f83e884ae6c63ac01e7c073db4f8f427007cdf4097390c441c1a5ad6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pomerium/pomerium/releases/download/v0.34.2/pomerium-linux-amd64.tar.gz"
      sha256 "d2d8d33d2534049d89cf3d5bd285fd2b31919d47f7e4b7002e9a684bf665be87"
    end
  end

  def install
    bin.install "pomerium"
  end
end
