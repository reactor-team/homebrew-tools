# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.16/reactor-cli_v1.20261215.16_darwin-arm64.tar.gz"
      sha256 "37f68cfc8fbc41f8d55081d1cef2cbb17cf7f40cfcd3a2416d38357f8c8e878e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.16/reactor-cli_v1.20261215.16_darwin-amd64.tar.gz"
      sha256 "22ce7b8be7ab6299258a0428a0d5b40495a3da262bc8455f25be24d22ff49cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.16/reactor-cli_v1.20261215.16_linux-arm64.tar.gz"
      sha256 "06ef7864b94201713521bf5d2f25edfcd5697950d7223b9a571c47b7a30b23a4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.16/reactor-cli_v1.20261215.16_linux-amd64.tar.gz"
      sha256 "ab313dd95216ce7f3c376a4ab114e9118b0781c136ab703efb42d402f3e7239e"
    end
  end

  def install
    bin.install "reactor"
    # `reactor upgrade` reads this file and prints the command instead of
    # replacing a binary that Homebrew owns.
    (lib/"reactor-cli/upgrade-command").write "brew upgrade reactor-team/tools/reactor-cli\n"
  end

  test do
    output = shell_output("#{bin}/reactor version 2>&1")
    assert_match version.to_s, output
    assert_equal "brew upgrade reactor-team/tools/reactor-cli\n",
                 (lib/"reactor-cli/upgrade-command").read
  end
end
