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
  version "1.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.0/zen-osx-arm64.tar.gz"
      sha256 "f5926bad5dc4fb09cd6c2e006c3bfcea160580cd0576870fc19400d4d524911c"
    end
    on_intel do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.0/zen-osx-x64.tar.gz"
      sha256 "630a588cae6012a27930850c91750b714f5fbbece8c4d454d6d14d724200afc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.0/zen-linux-arm64.tar.gz"
      sha256 "0822d47fc6417fd1f5cd5e00a9df06e7ff2414b6e206bbc4124415363df11567"
    end
    on_intel do
      url "https://github.com/zenvara-platform/cli/releases/download/1.4.0/zen-linux-x64.tar.gz"
      sha256 "1f732ace09b0c3283b19aaf61d9a68f80537b342f8189c7b96122cbc3b37906d"
    end
  end

  def install
    bin.install "zen"
  end

  test do
    system bin/"zen", "--version"
  end
end
