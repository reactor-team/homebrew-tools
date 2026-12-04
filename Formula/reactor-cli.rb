# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.4/reactor-cli_v1.20261204.4_darwin-arm64.tar.gz"
      sha256 "e234352227a762a0c9cb219aaf7a6f0a6c6d208b9b8860d126e85df5cc13c878"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.4/reactor-cli_v1.20261204.4_darwin-amd64.tar.gz"
      sha256 "a2db7341443f222e73eac7b3ae87de6b089dd17e9276f9ae60bd4b101930937b"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.4/reactor-cli_v1.20261204.4_linux-arm64.tar.gz"
      sha256 "9fa878fa137a000c588538440ca01025773b0cc61684b0dbcdc1113f20f44d49"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.4/reactor-cli_v1.20261204.4_linux-amd64.tar.gz"
      sha256 "181f9e77e147679ee0c3c91b2b282b7277a2780417c6d37b80673b8bbb6f731a"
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
