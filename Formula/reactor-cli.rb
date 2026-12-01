# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.6/reactor-cli_v1.20261201.6_darwin-arm64.tar.gz"
      sha256 "23b4904a233fa5796e182fcacbf96370912a3d2f4cf24972cab99bb8e30eaa44"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.6/reactor-cli_v1.20261201.6_darwin-amd64.tar.gz"
      sha256 "07f1eee74ef7b68e693a125bdaedd798913bed4ac241a0e7c6f972d6d449d671"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.6/reactor-cli_v1.20261201.6_linux-arm64.tar.gz"
      sha256 "89418e293d5924e96bec35b73a4d3ce0bd3576cc644901a26317cb8d27f9583d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.6/reactor-cli_v1.20261201.6_linux-amd64.tar.gz"
      sha256 "1492646d1a9fe731cef3fbb69f85540dfd99d59fed36c75124752d6e811acb61"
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
