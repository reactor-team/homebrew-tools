# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.7"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.7/reactor-cli_v1.20261230.7_darwin-arm64.tar.gz"
      sha256 "23dcbcb87ef63afc3c2a8cf7a54729fd6e04b344b73228c5062d96fa9c4f9528"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.7/reactor-cli_v1.20261230.7_darwin-amd64.tar.gz"
      sha256 "5383ba8434a458a8e93eb087cd2f3402bcd83364e3e1c4e65e7d0a7141cfddd7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.7/reactor-cli_v1.20261230.7_linux-arm64.tar.gz"
      sha256 "2fd8f0d310eed7169f03be7e074299d1b13d05f72b8ad26d2988e9ab55beab2d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.7/reactor-cli_v1.20261230.7_linux-amd64.tar.gz"
      sha256 "b3931b4794b8a6e49c42fae426a13bb5abc71fa7e21b3cfa0ef8544d26602623"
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
