# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.4/reactor-cli_v1.20261203.4_darwin-arm64.tar.gz"
      sha256 "888085c09701a785c8081a926707d7a14773d9ccabac63a49e643d2fa7f67984"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.4/reactor-cli_v1.20261203.4_darwin-amd64.tar.gz"
      sha256 "981dd0ea2ba4b0d0dcea27c482b97e57f8a60da2652e9ea714ea1a7c6a9e0573"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.4/reactor-cli_v1.20261203.4_linux-arm64.tar.gz"
      sha256 "4c3129f962d6ab2e06128a8798c461ff1ba533a2d8f6f427f9f36897ed2a738e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.4/reactor-cli_v1.20261203.4_linux-amd64.tar.gz"
      sha256 "0f7027837f3176c456436246863ece7304d1b03a82d971893097fe8d00035772"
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
