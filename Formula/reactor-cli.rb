# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.34"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.34/reactor-cli_v1.20261208.34_darwin-arm64.tar.gz"
      sha256 "1065bb3c60442c2e9d6d8d6d7ddbbb0b4fdc714b2259c9cfff64eb9ada5a07c0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.34/reactor-cli_v1.20261208.34_darwin-amd64.tar.gz"
      sha256 "bfe55e66dbb2ff149bd9384d528dfc03c71130dda7865d65e1bf55e932a926c6"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.34/reactor-cli_v1.20261208.34_linux-arm64.tar.gz"
      sha256 "e6bc59f36c2d6b38a4eede0d89b0755e5cb345fb4be46381a47923facd626c0f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.34/reactor-cli_v1.20261208.34_linux-amd64.tar.gz"
      sha256 "d58abf1be9faf9e03035432f1131c6d861e2ed2a9d4b82e7a2710fcde11f023f"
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
