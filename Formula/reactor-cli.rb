# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.19/reactor-cli_v1.20261130.19_darwin-arm64.tar.gz"
      sha256 "a5ccd571b52ee38bad81798019ed6b94f40653f8c2c585f4dac3069608dc72fc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.19/reactor-cli_v1.20261130.19_darwin-amd64.tar.gz"
      sha256 "bbe995acea2f2f64082f7a3d361f1582a5fa7337df6397db7d772ab3784c0b10"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.19/reactor-cli_v1.20261130.19_linux-arm64.tar.gz"
      sha256 "1f3eaa44139d77a27a5354a99c2473a276de90095d73e44ca5db0894e1f62bed"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.19/reactor-cli_v1.20261130.19_linux-amd64.tar.gz"
      sha256 "daa9ec5a2a9847666181faa2e56c23953af37a44feff9823ef1accb4ad77fd45"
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
