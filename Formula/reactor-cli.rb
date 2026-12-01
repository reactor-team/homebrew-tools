# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.8/reactor-cli_v1.20261201.8_darwin-arm64.tar.gz"
      sha256 "df881de26b11816b3ad9ee163f5ec58dd3ea15cda2cbeea9bd853e74ae134eea"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.8/reactor-cli_v1.20261201.8_darwin-amd64.tar.gz"
      sha256 "7c5671a5b30e217310565cbce9df52ff4f90362404caa39c7144d42ad04875c2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.8/reactor-cli_v1.20261201.8_linux-arm64.tar.gz"
      sha256 "653432dc285d565df01930a10fa2125df432d55c1bd46191b8e935b918650284"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.8/reactor-cli_v1.20261201.8_linux-amd64.tar.gz"
      sha256 "b873ecb47317b42a63b6efd2f4e35016d36141ae89cebbc6c4b0170e392eacb0"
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
