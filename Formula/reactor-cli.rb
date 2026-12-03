# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.16/reactor-cli_v1.20261203.16_darwin-arm64.tar.gz"
      sha256 "c40590bb5aea256dfa43d1099b966dd9df016b1d8d17e67a5cc1f06ae4812191"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.16/reactor-cli_v1.20261203.16_darwin-amd64.tar.gz"
      sha256 "e35c0d39afbe6c0d5905993d326017490bdf4871a2b6060fe0b9659c0e270eca"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.16/reactor-cli_v1.20261203.16_linux-arm64.tar.gz"
      sha256 "3b8541a0a55978bff02de54563135e53763f053b6cba71b9f2d0aeafc042977d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.16/reactor-cli_v1.20261203.16_linux-amd64.tar.gz"
      sha256 "5be9eaad391c05440a8672491accc6c826b3e1f59bf7b08d91317ebca28f4cca"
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
