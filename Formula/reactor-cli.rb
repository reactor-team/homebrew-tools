# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.9/reactor-cli_v1.20261204.9_darwin-arm64.tar.gz"
      sha256 "961668c49e32649297cf6fe11d9daf36616307b08569c6129c65927a26c372d0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.9/reactor-cli_v1.20261204.9_darwin-amd64.tar.gz"
      sha256 "056c77edafc6f8e9ff4c0ee44b76cb6d3894ecf539780f542b3a7ccbf040b4e4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.9/reactor-cli_v1.20261204.9_linux-arm64.tar.gz"
      sha256 "2a27624e7e5dad0ea367c9aaa96ae60c0e92fea904198ebf109f68cd47d16d36"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.9/reactor-cli_v1.20261204.9_linux-amd64.tar.gz"
      sha256 "627c88148c9a10558e9775fb5fe53220ca92c32f02e15610020b97199c76cb57"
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
