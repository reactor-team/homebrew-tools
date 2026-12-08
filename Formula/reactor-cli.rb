# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.15/reactor-cli_v1.20261208.15_darwin-arm64.tar.gz"
      sha256 "7c96116c68f9719f0f80193138cb01245d9a448a74d9e49376d5e891bc2655f3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.15/reactor-cli_v1.20261208.15_darwin-amd64.tar.gz"
      sha256 "ced60b6f425551a394c478dca629d3a9823a194d8967e7815d9ab0215a379fd7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.15/reactor-cli_v1.20261208.15_linux-arm64.tar.gz"
      sha256 "817f55776a13a1a870276d24d3dcae4df1ccc55c3e061d56d5993ba622a8c653"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.15/reactor-cli_v1.20261208.15_linux-amd64.tar.gz"
      sha256 "a822894c3674ba643e9c677644917f02d648b686b5103e9619f29b91ebf421d6"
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
