# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.12"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.12/reactor-cli_v1.20261223.12_darwin-arm64.tar.gz"
      sha256 "13f9c8b74e976e1c5d3fbe1458adb37b0afe2b5ee9c514a536a5ec1c5d445cec"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.12/reactor-cli_v1.20261223.12_darwin-amd64.tar.gz"
      sha256 "435ef7cd7be6eab32010ea82961df8fcfbaad0064f6017384b4d6d0110721db7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.12/reactor-cli_v1.20261223.12_linux-arm64.tar.gz"
      sha256 "696cb0c752e8d03f58e52fa6099ecc5d2a190a8a7f44cc56dae990f08b526ee7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.12/reactor-cli_v1.20261223.12_linux-amd64.tar.gz"
      sha256 "918cce04fb6f206afe0c4dd836ff8195bde477742abcade5d7160f74cf10dd1c"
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
