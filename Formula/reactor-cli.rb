# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.31"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.31/reactor-cli_v1.20261211.31_darwin-arm64.tar.gz"
      sha256 "117889ac2716ca0e97b7d5d640d5f373d0b0d141cee45ac6c7329326524b0bd3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.31/reactor-cli_v1.20261211.31_darwin-amd64.tar.gz"
      sha256 "c840a9bcb27a674eeabab828974ca652b0630813983df749754f05b0d0c45ba1"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.31/reactor-cli_v1.20261211.31_linux-arm64.tar.gz"
      sha256 "9f51b5a04d648bcf02c67a1000ea0258e090708439a48f260fce9635d3136d4b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.31/reactor-cli_v1.20261211.31_linux-amd64.tar.gz"
      sha256 "c152a47b6bb284a72dda8bbb643ec6caf1899b2e1006c9dee385e535a7748a06"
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
