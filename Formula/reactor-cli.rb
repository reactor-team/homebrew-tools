# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261205.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.4/reactor-cli_v1.20261205.4_darwin-arm64.tar.gz"
      sha256 "2e3cf174e380f986a5926395f99762c8fb68d7707e3818f915fb2da782f65522"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.4/reactor-cli_v1.20261205.4_darwin-amd64.tar.gz"
      sha256 "2679206d94937b6c872ca1f6fb2adc43308b43cb3167238bf9d3e0ae83f1e7fa"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.4/reactor-cli_v1.20261205.4_linux-arm64.tar.gz"
      sha256 "70e767e735461ac91ed86ded407c5e48b853230541c2f451bcd42adb3179de68"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.4/reactor-cli_v1.20261205.4_linux-amd64.tar.gz"
      sha256 "00afd871697c3186f94483770a52f8f0e61bf44fbd25e7652dc7da9081b0cce9"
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
