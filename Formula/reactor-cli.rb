# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.20/reactor-cli_v1.20261216.20_darwin-arm64.tar.gz"
      sha256 "2d978d8144a779041a44fd70b8b86448426196d775f8a485c23a84e6998151c8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.20/reactor-cli_v1.20261216.20_darwin-amd64.tar.gz"
      sha256 "2815129cfe282e8e792d69982a8f9920dd685a10027e4d2d538dd51b799fa674"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.20/reactor-cli_v1.20261216.20_linux-arm64.tar.gz"
      sha256 "952c2986487cf296e45de25f41ab137c6fbdbe8eb63d0e68a3263c422fb96ce6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.20/reactor-cli_v1.20261216.20_linux-amd64.tar.gz"
      sha256 "0f83abb02ba79404f590b047f9129cdc62a155ef5cbedae69b7aa544b82537c9"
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
