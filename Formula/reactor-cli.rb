# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.16/reactor-cli_v1.20261201.16_darwin-arm64.tar.gz"
      sha256 "0ddf5d7f423e4a54c3b98750af980868d3032a395ae790ba2f0696fe9287cc28"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.16/reactor-cli_v1.20261201.16_darwin-amd64.tar.gz"
      sha256 "4bc96b287810c0d85c1391a6a5f0c93110df4f9f87a2f89e135c68581812c708"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.16/reactor-cli_v1.20261201.16_linux-arm64.tar.gz"
      sha256 "27cb8d043874b0abf9cd851a7f0a857329e296f0ff3957a12fa78f1cb990a013"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.16/reactor-cli_v1.20261201.16_linux-amd64.tar.gz"
      sha256 "cba20f14bd4a4e57e29357d0b4cbef5774bc72d69274d2153374c111c5aaeb73"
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
