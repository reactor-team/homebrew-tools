# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.3/reactor-cli_v1.20261208.3_darwin-arm64.tar.gz"
      sha256 "40fd1a5a13eb50f96f20e47e2d9f50cda7d9157b54befae9b8bcd2d71ffa9287"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.3/reactor-cli_v1.20261208.3_darwin-amd64.tar.gz"
      sha256 "c7823c3e1fc7a0eae5609ac2fb698743c32e454adcf262020218f9c45aa6a901"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.3/reactor-cli_v1.20261208.3_linux-arm64.tar.gz"
      sha256 "8bbd1a7f155c50c284ba0f8bc7dc3810de72623e02d7dabf62ea20ea30299a91"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.3/reactor-cli_v1.20261208.3_linux-amd64.tar.gz"
      sha256 "3745b2e58a10a99abe04a46442278a9f1eb7516dc9672ade0c64ae14256ef7b5"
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
