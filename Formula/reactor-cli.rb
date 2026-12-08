# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.25"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.25/reactor-cli_v1.20261208.25_darwin-arm64.tar.gz"
      sha256 "3d93c6d0219be86171961f0a9edab38877d451d8b2bdbcadc2cc00afda0eb09a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.25/reactor-cli_v1.20261208.25_darwin-amd64.tar.gz"
      sha256 "c8c52df6efda43d6f724de0b00a22820b22d46759326442d0d9588b1819a679e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.25/reactor-cli_v1.20261208.25_linux-arm64.tar.gz"
      sha256 "90a6c17d16eebcb1498e28fe360b1b4c0779e586be0e4b0e4004d42216e2a265"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.25/reactor-cli_v1.20261208.25_linux-amd64.tar.gz"
      sha256 "5ef01d046b22a1597351415e67506a8e2e4343afb27650ef9964c18b8ce085b3"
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
