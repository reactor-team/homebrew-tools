# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.36"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.36/reactor-cli_v1.20261211.36_darwin-arm64.tar.gz"
      sha256 "72b282eceb09ef1a5764033a6a468fff1254ba381eab47aef50923d27f86ae23"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.36/reactor-cli_v1.20261211.36_darwin-amd64.tar.gz"
      sha256 "a32a510dbeb3a2d9d7ef25ef42f1a9f23840ec949aae1011aeb682fe97e1c031"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.36/reactor-cli_v1.20261211.36_linux-arm64.tar.gz"
      sha256 "8348a7fd1642055cdb8adac2e1e5fa034fe1296b62901f55425bdd0386d296fe"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.36/reactor-cli_v1.20261211.36_linux-amd64.tar.gz"
      sha256 "1901f8bac119f5c32d106cc1f50fa9a5e666cfd5451d05f7e6e38003f4c10f3f"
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
