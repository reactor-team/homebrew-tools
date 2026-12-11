# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.1/reactor-cli_v1.20261211.1_darwin-arm64.tar.gz"
      sha256 "8fb57c12dc50e8a5741e7385bf71128a7b5d5ee5e02bda441881e23d8e757248"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.1/reactor-cli_v1.20261211.1_darwin-amd64.tar.gz"
      sha256 "bcb2e32b7e9f8530ea14ed1acc19baf893ca7e9d7d699b3e6363682371c6ba44"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.1/reactor-cli_v1.20261211.1_linux-arm64.tar.gz"
      sha256 "5e7af66c7479fc332e2c2c96249ded2e22daed3d0d46c41f42389cf9cf682afc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.1/reactor-cli_v1.20261211.1_linux-amd64.tar.gz"
      sha256 "51b95b6a0227a24401b3c52f91ec28a1bf47c194c2b21657f2eddf5d1ffc4eca"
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
