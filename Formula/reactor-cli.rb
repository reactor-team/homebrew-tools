# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261222.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.9/reactor-cli_v1.20261222.9_darwin-arm64.tar.gz"
      sha256 "e744e45639aa459842a62b5148cae01bd428a3948b18831e66cec27830a6f9dc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.9/reactor-cli_v1.20261222.9_darwin-amd64.tar.gz"
      sha256 "1347a2b69b102247d8b11cfc3b58fbf1d9646fe5df0851c0d547bdf345134791"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.9/reactor-cli_v1.20261222.9_linux-arm64.tar.gz"
      sha256 "1dc9505953dca2a2242cf5810a8ab2879878a75239e215b76a3346f9bed94830"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.9/reactor-cli_v1.20261222.9_linux-amd64.tar.gz"
      sha256 "8facf51d2f9d597215bff1cb777180b5c68f23942edca5b4650a285f93a03fff"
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
