# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.8/reactor-cli_v1.20261202.8_darwin-arm64.tar.gz"
      sha256 "415c6731601467bb9d3888ac262205aa14ca138f2444647476f750d6c36aff23"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.8/reactor-cli_v1.20261202.8_darwin-amd64.tar.gz"
      sha256 "8534cd2c601a1a01478c79a671150e69745f3fad025488d4c0e9b85449d9c5a2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.8/reactor-cli_v1.20261202.8_linux-arm64.tar.gz"
      sha256 "9c1c9cf56d0ca022975f464960f32048b4a9d8a84d4e9e19f4c5b0e4490cc073"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.8/reactor-cli_v1.20261202.8_linux-amd64.tar.gz"
      sha256 "ddf5584ee718b0966a9b5bd3457ef343002cf2254b53af4aee4ed4653f5cce49"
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
