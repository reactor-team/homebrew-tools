# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.11/reactor-cli_v1.20261130.11_darwin-arm64.tar.gz"
      sha256 "c0105b9a49dd48db5a0fa0a9ae9510884eb0662cd3d3084d5ffd93268bdff718"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.11/reactor-cli_v1.20261130.11_darwin-amd64.tar.gz"
      sha256 "e40b737b87035e3026eb4809f82a83c1e25f84a1dcf0009fe3b9d47a74447295"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.11/reactor-cli_v1.20261130.11_linux-arm64.tar.gz"
      sha256 "6b2fe481f5338f317567a1af6b1c3227a8e9eab20cddfc59ee6b6d951884f8a4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.11/reactor-cli_v1.20261130.11_linux-amd64.tar.gz"
      sha256 "c3a8b527fe81cf81e3c2ea103bd419996b1adec8e44dd645c986079a5e7cdfed"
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
