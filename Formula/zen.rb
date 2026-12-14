# zen — Homebrew formula. Generated from cli-source packaging/homebrew/zen.rb.tmpl
# by the release workflow; do not edit by hand.
#
# Install:  brew install zenvara-platform/tap/zen
#
# Proprietary, prebuilt binary — downloads the official release archive per
# OS/arch and installs the `zen` executable; it never builds from source.
class Zen < Formula
  desc "Lightweight cross-platform CLI for Zenvara"
  homepage "https://github.com/zenvara-platform/cli"
  version "1.4.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.1/zen-osx-arm64.tar.gz"
      sha256 "344c0936c56c592f86496f34c3af32b3063876fe4b1d27bcd1585619549d23ae"
    end
    on_intel do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.1/zen-osx-x64.tar.gz"
      sha256 "c90845ffb048fc10b3025b77ac6bb5f4e40ddfca3245cb24ed2366e88d1b0d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.1/zen-linux-arm64.tar.gz"
      sha256 "b453b0b65b183589c9aa940ddcbb11ee85c2453319d2b6a5411e2ab336f58030"
    end
    on_intel do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.1/zen-linux-x64.tar.gz"
      sha256 "b2372f08b8240df3e38c4d8eecc6a2f30e74e663ccfba2acfc9c4dbaf29f942d"
    end
  end

  def install
    bin.install "zen"
  end

  test do
    system bin/"zen", "--version"
  end
end
