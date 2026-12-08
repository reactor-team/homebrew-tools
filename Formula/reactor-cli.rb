# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.36"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.36/reactor-cli_v1.20261208.36_darwin-arm64.tar.gz"
      sha256 "bbfd7db5a3e5a8e1c4b3346029a4e0888e2e0cd2cfad9cb6893c1de49e64dada"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.36/reactor-cli_v1.20261208.36_darwin-amd64.tar.gz"
      sha256 "116f2da25555b686d64c6f0c0e4d52283866bcd19797b9c7b779e78fa89075ba"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.36/reactor-cli_v1.20261208.36_linux-arm64.tar.gz"
      sha256 "a75b46aa2a5525430c42bf5b988e301f8ecceb086dfd5959dd919b457e19b24a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.36/reactor-cli_v1.20261208.36_linux-amd64.tar.gz"
      sha256 "777c1ed011fa42fdf39857085a20e9c4e7a56430c290f5989d6c5e8befeb128b"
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
