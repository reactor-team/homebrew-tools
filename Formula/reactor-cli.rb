# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.15/reactor-cli_v1.20261224.15_darwin-arm64.tar.gz"
      sha256 "bbc7d412e0d85ebaf1d57b00cc111a5d960f68157e719f311bffc48b231cd369"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.15/reactor-cli_v1.20261224.15_darwin-amd64.tar.gz"
      sha256 "ed6c25b74ce56c4410c52704ea2864f8521b76672f1675ed70c7de7fc98ce0bb"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.15/reactor-cli_v1.20261224.15_linux-arm64.tar.gz"
      sha256 "4bdc1dafe3e56537d51766861bf8656b5002155e4d6a4854b00731a147025fb2"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.15/reactor-cli_v1.20261224.15_linux-amd64.tar.gz"
      sha256 "73b100e7b0e39e9f369ffd9ea1cc6d5bbb5a6ab8c30319d8d9e37aa02628333a"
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
