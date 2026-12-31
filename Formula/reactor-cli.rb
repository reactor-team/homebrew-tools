# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261231.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.15/reactor-cli_v1.20261231.15_darwin-arm64.tar.gz"
      sha256 "372363e737057d5e23be8060f9d47cb01b83f969b39e58eae593395bb5d4d021"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.15/reactor-cli_v1.20261231.15_darwin-amd64.tar.gz"
      sha256 "ce4e9950d7379d853d97434a9bad5a4a558574c1d2c42164e6cd073a6197f377"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.15/reactor-cli_v1.20261231.15_linux-arm64.tar.gz"
      sha256 "9d5a34bbffcbaab851652a9115569affa1c1dd16010eef670d3f6d3d99cf136f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.15/reactor-cli_v1.20261231.15_linux-amd64.tar.gz"
      sha256 "0045d67aecb592f0400d22e9e5a1863fd5114d51dd287f4a2ea1c99c4f14aa7c"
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
