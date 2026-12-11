# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.9/reactor-cli_v1.20261211.9_darwin-arm64.tar.gz"
      sha256 "1114690e9509f87fcc7b78a26dd3b05c46e390b300bf569a7beb196662e5f1fc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.9/reactor-cli_v1.20261211.9_darwin-amd64.tar.gz"
      sha256 "9a087325de47415169affa97883598fa1c278865050391278967c9884ac5a632"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.9/reactor-cli_v1.20261211.9_linux-arm64.tar.gz"
      sha256 "2db46673566d572bd6e155d934da351b8600367d378d407d030f58925c711c30"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.9/reactor-cli_v1.20261211.9_linux-amd64.tar.gz"
      sha256 "d26a0680723581c80a7fe783f5a5296376277d072de9cb2440ceb517b1d82757"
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
