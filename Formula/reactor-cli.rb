# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261218.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.15/reactor-cli_v1.20261218.15_darwin-arm64.tar.gz"
      sha256 "464c97486ecfdb125064cb7f9702c5fa378032adb5f506df19cc8b89ab1cf507"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.15/reactor-cli_v1.20261218.15_darwin-amd64.tar.gz"
      sha256 "6511f0b134fbf8b218aa3c30936a07b97dfa9625ed97c93f39d0ef262ca1d8a0"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.15/reactor-cli_v1.20261218.15_linux-arm64.tar.gz"
      sha256 "5aa29e99b25aa8dcf9187d25beda290668156254f7b57361ff38dd84dbe91f75"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.15/reactor-cli_v1.20261218.15_linux-amd64.tar.gz"
      sha256 "220d95157bed3b0a66f81f46a584df44dc75698876f1c2cc3560e1eb52f0d2bc"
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
