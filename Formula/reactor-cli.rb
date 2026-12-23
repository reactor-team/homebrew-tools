# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.16/reactor-cli_v1.20261223.16_darwin-arm64.tar.gz"
      sha256 "23e785c41a11a2b2001e1310bd107ba6cd05bf55e0d7ae80da60d6620e8a8315"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.16/reactor-cli_v1.20261223.16_darwin-amd64.tar.gz"
      sha256 "88f91040818c4004117080d9341d642115a703e97c759c6d017c5e676fa1540c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.16/reactor-cli_v1.20261223.16_linux-arm64.tar.gz"
      sha256 "cc127f780180d2e716c9dfc119b9ba0a1f591ef86eacb7f0f7ac86b03b9d12ea"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.16/reactor-cli_v1.20261223.16_linux-amd64.tar.gz"
      sha256 "87663f1b10d9cb83edb69c9aece5eafe915b0915b2ebcff168020b7b05639645"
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
