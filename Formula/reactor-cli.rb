# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.16/reactor-cli_v1.20261204.16_darwin-arm64.tar.gz"
      sha256 "e8a7b4a315f354299c49053da9b6c01befaaf69bfade3481e46f4786d0aa7cbb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.16/reactor-cli_v1.20261204.16_darwin-amd64.tar.gz"
      sha256 "134995eff6f8003bfb359a3b1070126316f211263b76dc592bc762c76ac04acc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.16/reactor-cli_v1.20261204.16_linux-arm64.tar.gz"
      sha256 "c9e4f44da016b42862131a8c858e30547d3321c668d0e579a0e1b237354219f7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.16/reactor-cli_v1.20261204.16_linux-amd64.tar.gz"
      sha256 "472ad614330159c45959a8475e6d176b5d22ff9dcc044f5bac1b38acb83e23c1"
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
