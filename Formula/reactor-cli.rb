# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.31"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.31/reactor-cli_v1.20261215.31_darwin-arm64.tar.gz"
      sha256 "a1282b34de00be1b16409e373fcc4fa9b01a139e56571fd5c8aa04469bb70d3f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.31/reactor-cli_v1.20261215.31_darwin-amd64.tar.gz"
      sha256 "c0a587998dd8c8de709ca9e36eba43b3627e166023327c57a1bb343effac2917"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.31/reactor-cli_v1.20261215.31_linux-arm64.tar.gz"
      sha256 "e4e32712fe52d99759adbe75d802255daa71fcbfbace6bd1c670ec813c070ded"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.31/reactor-cli_v1.20261215.31_linux-amd64.tar.gz"
      sha256 "734b56de317ba7bbb808310709ed9c7c7d596eb19ac16ad319cd0fce23ed7bf6"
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
