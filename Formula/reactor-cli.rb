# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.24"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.24/reactor-cli_v1.20261130.24_darwin-arm64.tar.gz"
      sha256 "70b458b08a1791b74930f4e6cc2d807de8a8cefc32582b05deb2f509e5f4ed6c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.24/reactor-cli_v1.20261130.24_darwin-amd64.tar.gz"
      sha256 "efd1e22c7053f1ef4371ed695f014e6cf9708cd67dcc46ef7b2cef836762c517"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.24/reactor-cli_v1.20261130.24_linux-arm64.tar.gz"
      sha256 "a174796bfe9fe1fb7638a227458aa2899688fd3588b9e8ac6211b0a471d99bba"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.24/reactor-cli_v1.20261130.24_linux-amd64.tar.gz"
      sha256 "9988247997632d3d4141842100f0967acebd50e81f75e06b446b4c4edd134948"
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
