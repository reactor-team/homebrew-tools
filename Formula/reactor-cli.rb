# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.33"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.33/reactor-cli_v1.20261215.33_darwin-arm64.tar.gz"
      sha256 "00c9b92548dc276432dd0816030d4297d6547f75efa5f35d7829dcef3ade6c69"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.33/reactor-cli_v1.20261215.33_darwin-amd64.tar.gz"
      sha256 "bf21ac1a6ca1071c6947f56ef71e4565a7ea7dd15ebb1dac0aa161477697a74e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.33/reactor-cli_v1.20261215.33_linux-arm64.tar.gz"
      sha256 "e54573725d8d55d9df8711219d95dccbae1f15485bc5f507a26e7b81929f9235"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.33/reactor-cli_v1.20261215.33_linux-amd64.tar.gz"
      sha256 "9de4f516105be2de263589ab0635aed7998d65c56f03e5e2b06ad74a390c0846"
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
