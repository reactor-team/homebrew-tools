# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261222.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.3/reactor-cli_v1.20261222.3_darwin-arm64.tar.gz"
      sha256 "03f753b8a91b622b137db0264e7ae58aacef610f5656c720ef30e70d3fdbd5df"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.3/reactor-cli_v1.20261222.3_darwin-amd64.tar.gz"
      sha256 "19917405be2c0397744ef266643ae5595bd08370a8c0c6d64488869273e76182"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.3/reactor-cli_v1.20261222.3_linux-arm64.tar.gz"
      sha256 "5b5020ca62da8e5705ddf0db38a9767dfbc80fbe0232e6dece21c0117c7ac364"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.3/reactor-cli_v1.20261222.3_linux-amd64.tar.gz"
      sha256 "999bed1774aade37b6dee288988fc294b2b264a58c0c7e4b6f5ba0b08a745db2"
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
