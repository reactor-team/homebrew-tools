# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.2/reactor-cli_v1.20261208.2_darwin-arm64.tar.gz"
      sha256 "cf74c0c3e950c30606b77f7d82865cc735162794c3d9b6e4b4a14c809bdc06dc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.2/reactor-cli_v1.20261208.2_darwin-amd64.tar.gz"
      sha256 "30cdf579974694f8da0cd79983e25f0543046e45fdd8d350126a67d82c40b419"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.2/reactor-cli_v1.20261208.2_linux-arm64.tar.gz"
      sha256 "02f17d5d8e284d78a947acd2fe49e3032895d71cc5e1af9a9cfa0d1925c705d0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.2/reactor-cli_v1.20261208.2_linux-amd64.tar.gz"
      sha256 "0b0bca696ae5cf22da1c459ec5d3e2b9ab99a360d388bf401330f33d2eebf1b5"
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
