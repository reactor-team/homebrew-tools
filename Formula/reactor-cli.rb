# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.9/reactor-cli_v1.20261208.9_darwin-arm64.tar.gz"
      sha256 "2e2588b2aefb3880d59353127bce7b34918f0c25d166181689566cd18ecc205c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.9/reactor-cli_v1.20261208.9_darwin-amd64.tar.gz"
      sha256 "3b2b1b07d7f8ea5f1c6b0f6b8cd63659ac1c08e84c97762bc1b556d91593f5aa"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.9/reactor-cli_v1.20261208.9_linux-arm64.tar.gz"
      sha256 "9f41887ff77d15969ad5f926f64a9eb8c084fa6192f655b31c3b3d1dca2599c6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.9/reactor-cli_v1.20261208.9_linux-amd64.tar.gz"
      sha256 "31da50a81894326f6f0e5175e488271dc0e01382c437b3a58c451434ba0806db"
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
