# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.20/reactor-cli_v1.20261130.20_darwin-arm64.tar.gz"
      sha256 "a1b80ea11041c5e5f0f853de737b49fe4e8f920350c94e3423a843592e278cf4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.20/reactor-cli_v1.20261130.20_darwin-amd64.tar.gz"
      sha256 "17d28bd77458341981799e3f7f9d94215498239297271d16943270718fdc0452"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.20/reactor-cli_v1.20261130.20_linux-arm64.tar.gz"
      sha256 "d0c85074dc1575d95d242ac9501b2a3eb72fe09fee44c196bb6f29e2c2dfc382"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.20/reactor-cli_v1.20261130.20_linux-amd64.tar.gz"
      sha256 "ae0e84d2499e9c0444cabe0652c0cbda29fce5924dde3767f119e2c5d3fb6fa6"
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
