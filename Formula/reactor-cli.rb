# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.17"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.17/reactor-cli_v1.20261208.17_darwin-arm64.tar.gz"
      sha256 "f3e1068b2dbf71c192a581b235a4f04b5b62cd6c5b23025eb168c0ee0f90f9e7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.17/reactor-cli_v1.20261208.17_darwin-amd64.tar.gz"
      sha256 "327e2130aa75494bc9c3a4148a00dcfb57d6dd318e25eeb740fca4eaf38a5630"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.17/reactor-cli_v1.20261208.17_linux-arm64.tar.gz"
      sha256 "c1a902bd647264f1f40baab393d8fa0f31493d786b3262ba3c7901e477c3c200"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.17/reactor-cli_v1.20261208.17_linux-amd64.tar.gz"
      sha256 "540981134191336e4ad145fd59d2c29d99246d2b1841458c76573665ee8d8974"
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
