# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.3/reactor-cli_v1.20261216.3_darwin-arm64.tar.gz"
      sha256 "534fd0b7c4f4f388626f0304e429e30b0200b979df6a0888353bf78b0e119b39"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.3/reactor-cli_v1.20261216.3_darwin-amd64.tar.gz"
      sha256 "47879aaf0f4ef21003f4dcece502518a7aab1e035fce33536aeaf7f8f471bc26"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.3/reactor-cli_v1.20261216.3_linux-arm64.tar.gz"
      sha256 "6137330f8f62f38e6a6e5e56d5802ee6cfc695c72d9ae586acc0de457adfb26c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.3/reactor-cli_v1.20261216.3_linux-amd64.tar.gz"
      sha256 "6e76bfb8254b7b274d8d144a808cb6be8a78f6462eef19c0566c4331f9ca41cb"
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
