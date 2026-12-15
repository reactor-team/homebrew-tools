# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.21/reactor-cli_v1.20261215.21_darwin-arm64.tar.gz"
      sha256 "56f82c56118e29dbb16a53b92035476a52eb48e52bf3eb587692a8664f3f23da"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.21/reactor-cli_v1.20261215.21_darwin-amd64.tar.gz"
      sha256 "cc9cf786533ad4ff1f8026c176e03d40906e249f7a86d7b51452e7b91a555954"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.21/reactor-cli_v1.20261215.21_linux-arm64.tar.gz"
      sha256 "0608dcba4399f042e85dfc01af3539fdb7cf2a34777642188af8aac36f5a6884"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.21/reactor-cli_v1.20261215.21_linux-amd64.tar.gz"
      sha256 "e926031dee01755c035571cb643ed8570f6e36ffdebcf9b7462fedea926d91c6"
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
