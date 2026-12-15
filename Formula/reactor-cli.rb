# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.6/reactor-cli_v1.20261215.6_darwin-arm64.tar.gz"
      sha256 "3a62c209ffcbb73ee02067a1d12e2adfb770b3bb69718c89be96c53df8cc12ce"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.6/reactor-cli_v1.20261215.6_darwin-amd64.tar.gz"
      sha256 "262080cc492d396962580182f6aa54314e41d559c21258135eb1c27d03c33b17"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.6/reactor-cli_v1.20261215.6_linux-arm64.tar.gz"
      sha256 "7da3119bdaf741682f6367d770d1b620632587d7c1b04052ca2fc10046a0edc4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.6/reactor-cli_v1.20261215.6_linux-amd64.tar.gz"
      sha256 "b295deca5082b6ca6479a74c01f6bd1842ba920bc030d44708fc1614599efd6e"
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
