# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.11/reactor-cli_v1.20261221.11_darwin-arm64.tar.gz"
      sha256 "cf6e8fa01e42d61cdbb6729de94f82b15502be61a0ffb3e4494c55d1250686ab"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.11/reactor-cli_v1.20261221.11_darwin-amd64.tar.gz"
      sha256 "d6009a35405a62607a0f7b4e89cf68a60fd36157be71e927d681b1dbdfe54fdf"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.11/reactor-cli_v1.20261221.11_linux-arm64.tar.gz"
      sha256 "9ac2308872421652ee7e4220e9809f6ba7f7ee1e412d538282b22700df3898ef"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.11/reactor-cli_v1.20261221.11_linux-amd64.tar.gz"
      sha256 "f170d26b064f7e7bc2394a03e43354b4454baf4b3824d236a99e1fb853e3e1bc"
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
