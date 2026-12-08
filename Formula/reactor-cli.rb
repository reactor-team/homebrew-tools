# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.22"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.22/reactor-cli_v1.20261208.22_darwin-arm64.tar.gz"
      sha256 "251bb30edb7c0695b9a83b489beefa8054b6480944ee74b541ee319109e2d947"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.22/reactor-cli_v1.20261208.22_darwin-amd64.tar.gz"
      sha256 "1d31f8b2a96a8e786b7b980e9b302dfec7138d81be7a7ccf5785f14a43369a22"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.22/reactor-cli_v1.20261208.22_linux-arm64.tar.gz"
      sha256 "03d6d3ee11362cf2eadbf85260b914464af1d4c867c234fff7823661232030ee"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.22/reactor-cli_v1.20261208.22_linux-amd64.tar.gz"
      sha256 "7241547357c00702ce1635a983d2beafa8eb5e7b88fad097d75f193ab3999f5f"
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
