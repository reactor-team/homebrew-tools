# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.15/reactor-cli_v1.20261201.15_darwin-arm64.tar.gz"
      sha256 "704c2e9bebce5e06893771e8b8f989a44bf27476419b41c19c59cc0615cf0fc8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.15/reactor-cli_v1.20261201.15_darwin-amd64.tar.gz"
      sha256 "ce7c21eeff948e9bdd26af39f2e14c98e4b3e11b11626d08b572ff0db3eb899e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.15/reactor-cli_v1.20261201.15_linux-arm64.tar.gz"
      sha256 "e0151f0177bb836169b4f5a49225d98e7e874a27d57be2484a698899a8f00831"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.15/reactor-cli_v1.20261201.15_linux-amd64.tar.gz"
      sha256 "72df2426519757104d2a29bf50ab978fd2f2f63dd57701bda84e3f7ce58f1ab7"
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
