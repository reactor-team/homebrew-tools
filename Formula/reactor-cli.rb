# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.16/reactor-cli_v1.20261130.16_darwin-arm64.tar.gz"
      sha256 "e1525e996ce5a0788a8adf80b44b7f508864d23e46bcc12e46d0a5825ecc4692"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.16/reactor-cli_v1.20261130.16_darwin-amd64.tar.gz"
      sha256 "be503a302cd7ba7f9fab0b53d40bf88154fbab772f04be61adaecf03b8a34763"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.16/reactor-cli_v1.20261130.16_linux-arm64.tar.gz"
      sha256 "05036bb0e1c1f00aa753f10d264f67b2a151ff9176b592fe805a51f81094c07b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.16/reactor-cli_v1.20261130.16_linux-amd64.tar.gz"
      sha256 "630a1e4fb45425fb0a177eb1ba74320ae383b692d8d89c604abd3c863abe499c"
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
