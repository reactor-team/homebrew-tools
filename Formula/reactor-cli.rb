# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261214.7"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.7/reactor-cli_v1.20261214.7_darwin-arm64.tar.gz"
      sha256 "c6fd2a8625c9c5ca5db33bf66dd7263f7c90a19bb6dc217684a22baf70b83890"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.7/reactor-cli_v1.20261214.7_darwin-amd64.tar.gz"
      sha256 "25baec8079c16e60b4e99a3399afe6b349ad4483b76f8a03eace0f1480597246"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.7/reactor-cli_v1.20261214.7_linux-arm64.tar.gz"
      sha256 "1f46755e35215f8de8d37b8f180ea905b35fa0c15320ed1f848492a61a7dd0b2"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.7/reactor-cli_v1.20261214.7_linux-amd64.tar.gz"
      sha256 "89097ae1a7abfcbe6165f17f5910e9bb4ecec03729c0aaae26a1134a01299202"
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
