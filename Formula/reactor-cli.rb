# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.28"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.28/reactor-cli_v1.20261211.28_darwin-arm64.tar.gz"
      sha256 "f82f1c0dee06e7c2a284ff90099727b4beb2de3a7e5e56a1443e2959259ee218"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.28/reactor-cli_v1.20261211.28_darwin-amd64.tar.gz"
      sha256 "98f6c8baf99f851ad62dd8d3e5404ff5357074d287d5e596cbc162b2ddeeb815"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.28/reactor-cli_v1.20261211.28_linux-arm64.tar.gz"
      sha256 "c8ba67b3c5713b72f5eb1e5b0ff9686351c1fd6d5bfb17461dc340939d92e28b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.28/reactor-cli_v1.20261211.28_linux-amd64.tar.gz"
      sha256 "70d4cf66c4c0b4b19db302f58d9f6c8022a9e00c356e5ceb474e5ae00d657c39"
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
