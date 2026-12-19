# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261219.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.1/reactor-cli_v1.20261219.1_darwin-arm64.tar.gz"
      sha256 "5c7fe13b32c32b2a6bcfaa45da2cfe0a9bea1303c51b3102320fd985b11d1b7c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.1/reactor-cli_v1.20261219.1_darwin-amd64.tar.gz"
      sha256 "f238509cfd9f2bab94793cf969b047c9f543895d1c55a4bf77395d1766702bd4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.1/reactor-cli_v1.20261219.1_linux-arm64.tar.gz"
      sha256 "f1f6e82e6cc6fff7311887b0166460d1ad526077ae5dbfb228906d4d59f3adff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.1/reactor-cli_v1.20261219.1_linux-amd64.tar.gz"
      sha256 "c5e59cbcabe786a4610fa45cd494173b7fed0e48abffdd26c0100f949ad4103d"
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
