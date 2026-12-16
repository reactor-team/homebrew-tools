# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.1/reactor-cli_v1.20261216.1_darwin-arm64.tar.gz"
      sha256 "7687fe0dcf137e413973769b8db05b82fcf3477f37a690a209c7f9ffb49bf93d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.1/reactor-cli_v1.20261216.1_darwin-amd64.tar.gz"
      sha256 "9ae059411ac2e7a260203bc877199ecc38d11dcbe187525d9146dba4a9633618"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.1/reactor-cli_v1.20261216.1_linux-arm64.tar.gz"
      sha256 "6f725dfb812612fd59b73d8a274e4db5b116e64fc02975c2d16933eb93eed769"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.1/reactor-cli_v1.20261216.1_linux-amd64.tar.gz"
      sha256 "69c0a8fd53255f0d18b99f304e6c6ace17898a4d974a9ef2b5112f8aa86df14a"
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
