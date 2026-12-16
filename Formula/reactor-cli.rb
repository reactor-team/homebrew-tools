# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.17"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.17/reactor-cli_v1.20261216.17_darwin-arm64.tar.gz"
      sha256 "3c59b62d97d9fa99b7eed5d41a215b95892cdc8f178c2aeea0d1f0135480e21f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.17/reactor-cli_v1.20261216.17_darwin-amd64.tar.gz"
      sha256 "0b8e36a2c6c15280f9c28e004d6d81cbd3ccdfb19ba6cfc8817dcd67a04acaf5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.17/reactor-cli_v1.20261216.17_linux-arm64.tar.gz"
      sha256 "1ba19da76d2579e97436c1dc8e733b35c38f5219a988df4547f8fbd15394186b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.17/reactor-cli_v1.20261216.17_linux-amd64.tar.gz"
      sha256 "4c09e692f97bcbfb1598ef0663cc6e113cfe40827531fd856889c94f06b567fb"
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
