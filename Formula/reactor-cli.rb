# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.8/reactor-cli_v1.20261208.8_darwin-arm64.tar.gz"
      sha256 "53090afbd58237740ed6a71423d77adb1a6322d185abb3601e5a7fd1c4d1c2ff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.8/reactor-cli_v1.20261208.8_darwin-amd64.tar.gz"
      sha256 "64cede09c55eb8401e3908188c3972b578b282ead6b13f6056d5b482be0e7516"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.8/reactor-cli_v1.20261208.8_linux-arm64.tar.gz"
      sha256 "6ddd8a6b286045d3603bdf847ae1e02b3cdf7e76f2be13027c41eb53742ad8ff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.8/reactor-cli_v1.20261208.8_linux-amd64.tar.gz"
      sha256 "e65d7f1a0b78ce00697ef6ed0497c8519c769f25cbd1efd1f196ebf229143f9e"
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
