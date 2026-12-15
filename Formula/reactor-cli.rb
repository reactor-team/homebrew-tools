# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.15/reactor-cli_v1.20261215.15_darwin-arm64.tar.gz"
      sha256 "1cdff7591fb2cfd2d587f6a05090aae336108df264c9d020412f9f8b137b4fef"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.15/reactor-cli_v1.20261215.15_darwin-amd64.tar.gz"
      sha256 "17b78e7466671f6e859ffde985c38bb427e2250245d92d8515a40355cba02ee9"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.15/reactor-cli_v1.20261215.15_linux-arm64.tar.gz"
      sha256 "28c1ddfd9fed33e717d89da0ff0b594780fdc907e23254d93c871d976449cc19"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.15/reactor-cli_v1.20261215.15_linux-amd64.tar.gz"
      sha256 "ceb7149b73676a76c38ae02d0f2ab16d8530fe84ba980bfdd81969a024e68acb"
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
