# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261228.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.1/reactor-cli_v1.20261228.1_darwin-arm64.tar.gz"
      sha256 "60244e7501e4035ec1ccdda185e88165ffb97ada053fb1a4e91c94ff38f087ab"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.1/reactor-cli_v1.20261228.1_darwin-amd64.tar.gz"
      sha256 "cdc73c6af31d4f01d5bce5e0c4c28acb8eda74b9ffe861cee79c045b5777b5a2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.1/reactor-cli_v1.20261228.1_linux-arm64.tar.gz"
      sha256 "36ff05c5fb87889f8fbebfa96dfb0b2b75f696792508e898334447060f9cb911"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.1/reactor-cli_v1.20261228.1_linux-amd64.tar.gz"
      sha256 "0f3992b04c1fd9e55fafdeb7ff199c0ea8ee1fe9bf3f4065209450aa7e863fc2"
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
