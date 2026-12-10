# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261210.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.4/reactor-cli_v1.20261210.4_darwin-arm64.tar.gz"
      sha256 "630cbee932d79e328d330d3ea6d9b0964f847919e43d6e325ced26d3e3fb7c64"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.4/reactor-cli_v1.20261210.4_darwin-amd64.tar.gz"
      sha256 "6bfed3911cfe0f5b9442107f8e7f158b812fdff44b4ff14558f021a5948a9187"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.4/reactor-cli_v1.20261210.4_linux-arm64.tar.gz"
      sha256 "dd99bf849daad00d1b9bd74f98a5e1710460c3dc9dc66b7c7df23d7f8068e45c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.4/reactor-cli_v1.20261210.4_linux-amd64.tar.gz"
      sha256 "3b12c74e8fb3090c98c495af96f0e936f9cd331d429e7ad508800bf06aefe44a"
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
