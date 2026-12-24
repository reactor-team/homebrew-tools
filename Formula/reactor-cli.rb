# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.10"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.10/reactor-cli_v1.20261224.10_darwin-arm64.tar.gz"
      sha256 "15672290435cb7aae5ff9ffbe2d4ebf4d704ea826654d2cf5da376483a1d898b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.10/reactor-cli_v1.20261224.10_darwin-amd64.tar.gz"
      sha256 "976ccc1678abe937ce93ffc6ff5ea17689a721fdd51b8154082aae853369d1fc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.10/reactor-cli_v1.20261224.10_linux-arm64.tar.gz"
      sha256 "32ea17cad16f6599c540754dd5266c9f44a76a06efe11d230bcb4d56a4b32a10"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.10/reactor-cli_v1.20261224.10_linux-amd64.tar.gz"
      sha256 "e95bf2ff1ec71f0c3902d3fc3bcc17de68776991a24073e8c89520a93841bbff"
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
