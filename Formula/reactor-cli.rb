# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.3/reactor-cli_v1.20261203.3_darwin-arm64.tar.gz"
      sha256 "80ac23757beeb684ada50c6c51d95a06190d5a61f9bc045cfbf1013137c6c318"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.3/reactor-cli_v1.20261203.3_darwin-amd64.tar.gz"
      sha256 "a7b1671a11a9996172a7d556a39e6bf8de28725b850d390af61347603c26d008"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.3/reactor-cli_v1.20261203.3_linux-arm64.tar.gz"
      sha256 "fe1c219f184cc3e600a8ea678b13dba260355e6a37dcdcea9b7d82704ffea3db"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.3/reactor-cli_v1.20261203.3_linux-amd64.tar.gz"
      sha256 "006b15e051c72e44739c7355f1fb02a02bddf452d890944bf62eebd780727984"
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
